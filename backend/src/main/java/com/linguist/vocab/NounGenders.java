package com.linguist.vocab;

import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;
import java.util.regex.Pattern;
import java.util.stream.Collectors;

import org.springframework.stereotype.Service;

import com.linguist.ai.ReaderAiDtos.WordMeaning;
import com.linguist.vocab.VocabularyItemRepository.NounGender;

/**
 * Replaces the gender the model gave with the one the pipeline decided from the articles (vocabulary_items.gender).
 * The model is wrong too often ("der Land"), so its answer is never shown: a noun the pipeline is not sure about
 * has no gender. Applied when a meaning is served, so meanings already in llm_cache are corrected too.
 */
@Service
public class NounGenders {

    /** Some answers give the lemma with its article ("der Artikel", "l'école"). */
    private static final Pattern LEADING_ARTICLE =
            Pattern.compile("^(?:(?:der|die|das|le|la|les|un|une)\\s+|l['’])(?=\\S)", Pattern.CASE_INSENSITIVE);

    private final VocabularyItemRepository items;

    public NounGenders(VocabularyItemRepository items) {
        this.items = items;
    }

    public WordMeaning apply(String lang, WordMeaning meaning) {
        return meaning == null ? null : applyAll(lang, Map.of("", meaning)).get("");
    }

    /** Meanings in one language, corrected; the keys stay the same. */
    public Map<String, WordMeaning> applyAll(String lang, Map<String, WordMeaning> meanings) {
        List<String> lemmas = meanings.values().stream().filter(NounGenders::isNoun)
                .flatMap(m -> lookups(lang, withoutArticle(m.lemma())).stream()).distinct().toList();
        Map<String, String> genders = lemmas.isEmpty() ? Map.of() : items.findNounGenders(lang, lemmas).stream()
                .collect(Collectors.toMap(NounGender::getLemma, NounGender::getGender));
        Map<String, WordMeaning> result = new HashMap<>();
        meanings.forEach((key, m) -> result.put(key, isNoun(m) ? correct(lang, m, genders) : m.withLemmaAndGender(m.lemma(), null)));
        return result;
    }

    private static WordMeaning correct(String lang, WordMeaning noun, Map<String, String> genders) {
        String lemma = withoutArticle(noun.lemma());
        return noun.withLemmaAndGender(lemma, lookups(lang, lemma).stream().map(genders::get)
                .filter(Objects::nonNull).findFirst().orElse(null));
    }

    private static boolean isNoun(WordMeaning m) {
        return m.partOfSpeech().toLowerCase(Locale.ROOT).startsWith("noun");
    }

    static String withoutArticle(String lemma) {
        return LEADING_ARTICLE.matcher(lemma.strip()).replaceFirst("");
    }

    /** The word itself; a German word with hyphens has the gender of its last part ("EU-Kommission"). */
    private static List<String> lookups(String lang, String lemma) {
        String word = lemma.toLowerCase(Locale.ROOT);
        int hyphen = word.lastIndexOf('-');
        return "de".equals(lang) && hyphen > 0 && hyphen < word.length() - 1
                ? List.of(word, word.substring(hyphen + 1)) : List.of(word);
    }
}
