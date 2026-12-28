package com.linguist.ai;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.charset.StandardCharsets;
import java.text.Normalizer;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import java.util.function.Function;
import java.util.stream.Collectors;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.io.Resource;
import org.springframework.stereotype.Service;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;

/**
 * Rewrites the sentences of an article that are too hard for one learner. The model writes; plain code decides: a
 * rewrite is used only if it has fewer new words than the original, no new numbers, no new "you" and a similar length, and a second
 * model call finds its meaning unchanged. Otherwise the learner keeps the original.
 * Answers are cached per sentence and set of new words, so learners who miss the same words share them.
 */
@Service
public class SentenceSimplifier {

    private static final Logger log = LoggerFactory.getLogger(SentenceSimplifier.class);
    static final String OPERATION = "easier_sentence";
    private static final java.util.regex.Pattern NUMBER = java.util.regex.Pattern.compile("\\p{Nd}+");

    /** "You" and "your"; German "Sie/Ihr" also means "she/her", so it is left out. A model likes to turn "her" into it. */
    private static final Set<String> YOU = Set.of("du", "dich", "dir", "dein", "deine", "deinen", "deinem", "deiner", "deines",
            "euch", "euer", "eure", "tu", "toi", "ton", "ta", "tes", "vous", "votre", "vos",
            "तू", "तुम", "तुम्हारा", "तुम्हारे", "तुम्हारी", "आप", "आपका", "आपके", "आपकी", "आपको");

    private final ExplainService model;
    private final LlmCacheService cache;
    private final String modelName;
    private final String rewriteTemplate;
    private final String checkTemplate;

    public SentenceSimplifier(ExplainService model, LlmCacheService cache,
                              @Value("${spring.ai.openai.chat.options.model}") String modelName,
                              @Value("classpath:prompts/easier_sentences.st") Resource rewrite,
                              @Value("classpath:prompts/check_easier.st") Resource check) {
        this.model = model;
        this.cache = cache;
        this.modelName = modelName;
        this.rewriteTemplate = read(rewrite);
        this.checkTemplate = read(check);
    }

    /** newWords: the words of text this learner probably does not know. */
    public record HardSentence(long sentenceId, String text, List<String> newWords) {}

    /** key: finds this rewrite again (see {@link #find}). */
    public record Easier(long sentenceId, String text, String key) {}

    /** The llm_cache value; text is null when no rewrite was good enough, so it is not tried again. */
    record Stored(long sentenceId, String text) {}

    public record Rewrites(@NotNull List<@NotNull @Valid Rewrite> sentences) {}

    public record Rewrite(int number, @NotBlank String text) {}

    public record MeaningCheck(@NotNull List<@NotNull @Valid Verdict> pairs) {}

    /** original and easier: what each says, in English. Writing that first makes the verdict far more reliable. */
    public record Verdict(int number, @NotBlank String original, @NotBlank String easier,
                          @NotNull @Pattern(regexp = "same|different") String verdict) {}

    /** newWordsIn: the words of a rewrite (first argument: its sentence) the learner probably does not know. */
    public List<Easier> simplify(String language, String level, String title, List<HardSentence> sentences,
                                 Function<Map<Long, String>, Map<Long, List<String>>> newWordsIn) {
        Map<Long, String> keys = new HashMap<>();
        sentences.forEach(s -> keys.put(s.sentenceId(), key(language, level, s)));
        Map<String, Stored> cached = cache.findAll(keys.values(), Stored.class);
        List<HardSentence> missing = sentences.stream().filter(s -> !cached.containsKey(keys.get(s.sentenceId()))).toList();
        cache.recordLookups(OPERATION, sentences.size() - missing.size(), missing.size());

        Map<Long, String> texts = new HashMap<>();
        cached.values().stream().filter(s -> s.text() != null).forEach(s -> texts.put(s.sentenceId(), s.text()));
        if (!missing.isEmpty()) {
            Map<Long, String> written = write(language, level, title, missing, newWordsIn);
            for (HardSentence s : missing) {
                String text = written.get(s.sentenceId());
                cache.store(keys.get(s.sentenceId()), OPERATION, modelName, new Stored(s.sentenceId(), text));
                if (text != null) {
                    texts.put(s.sentenceId(), text);
                }
            }
        }
        return sentences.stream().filter(s -> texts.containsKey(s.sentenceId()))
                .map(s -> new Easier(s.sentenceId(), texts.get(s.sentenceId()), keys.get(s.sentenceId()))).toList();
    }

    /** The text of a rewrite the learner was shown, or null if key is not one of this sentence. */
    public String find(String key, long sentenceId) {
        Stored stored = cache.findAll(List.of(key), Stored.class).get(key);
        return stored == null || stored.sentenceId() != sentenceId ? null : stored.text();
    }

    private Map<Long, String> write(String language, String level, String title, List<HardSentence> sentences,
                                    Function<Map<Long, String>, Map<Long, List<String>>> newWordsIn) {
        Map<Long, String> best = new HashMap<>();
        Map<Long, Integer> fewest = new HashMap<>(); // new words in the best version so far, the original included
        sentences.forEach(s -> fewest.put(s.sentenceId(), s.newWords().size()));
        List<HardSentence> todo = sentences;
        for (int attempt = 1; attempt <= 2 && !todo.isEmpty(); attempt++) {
            Map<Long, String> written;
            try {
                written = rewrite(language, level, title, todo);
            } catch (AiResultException ex) {
                if (best.isEmpty()) {
                    throw ex;
                }
                break; // the first attempt already gave something usable
            }
            Map<Long, List<String>> remaining = newWordsIn.apply(written);
            List<HardSentence> again = new ArrayList<>();
            for (HardSentence s : todo) {
                String text = written.get(s.sentenceId());
                List<String> left = remaining.getOrDefault(s.sentenceId(), List.of());
                log.debug("Attempt {}, sentence {}: {} → {} still new: {}", attempt, s.sentenceId(), s.text(), text, left);
                if (text != null && left.size() < fewest.get(s.sentenceId()) && plausible(s.text(), text)) {
                    best.put(s.sentenceId(), text);
                    fewest.put(s.sentenceId(), left.size());
                }
                if (text == null || !left.isEmpty() || !best.containsKey(s.sentenceId())) {
                    Set<String> avoid = new TreeSet<>(s.newWords());
                    avoid.addAll(left);
                    again.add(new HardSentence(s.sentenceId(), s.text(), List.copyOf(avoid)));
                }
            }
            todo = again;
        }
        removeChangedMeanings(language, sentences, best);
        return best;
    }

    private Map<Long, String> rewrite(String language, String level, String title, List<HardSentence> sentences) {
        StringBuilder numbered = new StringBuilder();
        for (int i = 0; i < sentences.size(); i++) {
            numbered.append(i + 1).append(". ").append(oneLine(sentences.get(i).text())).append("\n   too hard: ")
                    .append(String.join(", ", sentences.get(i).newWords())).append('\n');
        }
        Rewrites answer = model.call(rewriteTemplate, Map.of("target_language", name(language), "level", level,
                "title", title, "sentences", numbered.toString()), Rewrites.class);
        Map<Long, String> texts = new HashMap<>();
        for (Rewrite r : answer.sentences()) {
            if (r.number() >= 1 && r.number() <= sentences.size()) {
                texts.put(sentences.get(r.number() - 1).sentenceId(), oneLine(r.text()));
            }
        }
        return texts;
    }

    private void removeChangedMeanings(String language, List<HardSentence> sentences, Map<Long, String> best) {
        List<HardSentence> rewritten = sentences.stream().filter(s -> best.containsKey(s.sentenceId())).toList();
        if (rewritten.isEmpty()) {
            return;
        }
        StringBuilder pairs = new StringBuilder();
        for (int i = 0; i < rewritten.size(); i++) {
            pairs.append(i + 1).append(". original: ").append(oneLine(rewritten.get(i).text())).append("\n   easier: ")
                    .append(best.get(rewritten.get(i).sentenceId())).append('\n');
        }
        MeaningCheck check = model.call(checkTemplate,
                Map.of("target_language", name(language), "pairs", pairs.toString()), MeaningCheck.class);
        int easier = best.size();
        Set<Integer> same = check.pairs().stream().filter(v -> v.verdict().equals("same")).map(Verdict::number)
                .collect(Collectors.toSet());
        for (int i = 0; i < rewritten.size(); i++) {
            if (!same.contains(i + 1)) { // judged different, or not judged at all
                String text = best.remove(rewritten.get(i).sentenceId());
                log.debug("Changed meaning: {} → {}", rewritten.get(i).text(), text);
            }
        }
        log.info("Easier sentences: {} asked, {} had fewer new words, {} kept their meaning",
                sentences.size(), easier, best.size());
    }

    /** Whether a word of the original comes back without its accents ("tué" → "tue", another word). */
    private static boolean losesAccents(String original, String easier) {
        Set<String> before = words(original);
        Set<String> after = words(easier);
        return before.stream().anyMatch(w -> {
            String plain = Normalizer.normalize(w, Normalizer.Form.NFD).replaceAll("[\\u0300-\\u036F]", "");
            return !plain.equals(w) && !before.contains(plain) && after.contains(plain) && !after.contains(w);
        });
    }

    /** No numbers, no "you" and no lost accents: nothing the original does not have, and not a different text altogether by length. */
    static boolean plausible(String original, String easier) {
        Set<String> addressed = words(easier);
        addressed.retainAll(YOU);
        if (!words(original).containsAll(addressed) || losesAccents(original, easier)) {
            return false;
        }
        Set<String> known = numbers(original);
        return known.containsAll(numbers(easier)) && easier.length() <= original.length() * 2 + 20
                && easier.length() * 5 >= original.length();
    }

    private static Set<String> words(String text) {
        return new HashSet<>(List.of(text.toLowerCase(Locale.ROOT).split("[^\\p{L}\\p{M}]+")));
    }

    private static Set<String> numbers(String text) {
        return NUMBER.matcher(text).results().map(r -> r.group()).collect(Collectors.toCollection(HashSet::new));
    }

    private String key(String language, String level, HardSentence s) {
        return cache.key(OPERATION, Map.of("sentenceId", s.sentenceId(), "sentence", s.text(), "language", language,
                "level", level, "newWords", new TreeSet<>(s.newWords()), "model", modelName,
                "template", LlmCacheService.sha256(rewriteTemplate + checkTemplate)));
    }

    private static String name(String language) {
        return ExplainService.LANGUAGE_NAMES.getOrDefault(language, language);
    }

    private static String oneLine(String text) {
        return text.strip().replaceAll("\\s+", " ");
    }

    private static String read(Resource resource) {
        try {
            return resource.getContentAsString(StandardCharsets.UTF_8);
        } catch (IOException ex) {
            throw new UncheckedIOException("Cannot read prompt template " + resource, ex);
        }
    }
}
