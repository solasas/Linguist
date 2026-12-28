package com.linguist.reader;

import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.UUID;

import org.springframework.stereotype.Service;

import com.linguist.ai.ExplainService.Learner;
import com.linguist.ai.SentenceSimplifier;
import com.linguist.ai.SentenceSimplifier.Easier;
import com.linguist.ai.SentenceSimplifier.HardSentence;
import com.linguist.content.ContentItem;
import com.linguist.content.ContentSentence;
import com.linguist.content.ContentSentenceRepository;
import com.linguist.profile.CefrLevel;
import com.linguist.reader.ReaderDtos.EasierSentenceView;
import com.linguist.reader.ReaderDtos.WordSpan;
import com.linguist.vocab.KnownWords;
import com.linguist.vocab.KnownWords.Span;
import com.linguist.vocab.NewWordFinder;

/** "i+1 news": which sentences are too hard for this learner (plain code), and their easier versions. */
@Service
public class EasierReading {

    /** At most this share of an article's words should be new; sentences above it are candidates for rewriting. */
    static final double TARGET_NEW_SHARE = 0.05;
    /** What a rewrite is expected to remove of a sentence's new words (measured on real articles: about 60%). */
    static final double EXPECTED_REDUCTION = 0.6;

    private final ContentSentenceRepository sentences;
    private final KnownWords knownWords;
    private final NewWordFinder finder;
    private final SentenceSimplifier simplifier;

    public EasierReading(ContentSentenceRepository sentences, KnownWords knownWords, NewWordFinder finder,
                         SentenceSimplifier simplifier) {
        this.sentences = sentences;
        this.knownWords = knownWords;
        this.finder = finder;
        this.simplifier = simplifier;
    }

    /** complete: false for headlines, menu text and sentences the splitter cut in two; those are never rewritten. */
    record Load(long sentenceId, int words, int newWords, boolean complete) {
        Load(long sentenceId, int words, int newWords) {
            this(sentenceId, words, newWords, true);
        }

        double share() {
            return words == 0 ? 0 : (double) newWords / words;
        }
    }

    /**
     * The sentences to rewrite: hardest first, only ones above the target share, and only until the article as a
     * whole is expected to reach the target, so everything the learner can already read stays as published.
     */
    static Set<Long> tooHard(List<Load> loads) {
        int words = loads.stream().mapToInt(Load::words).sum();
        double unknown = loads.stream().mapToInt(Load::newWords).sum();
        Set<Long> chosen = new HashSet<>();
        for (Load load : loads.stream().filter(l -> l.complete() && l.share() > TARGET_NEW_SHARE)
                .sorted(Comparator.comparingDouble(Load::share).reversed()).toList()) {
            if (unknown <= words * TARGET_NEW_SHARE) {
                break;
            }
            chosen.add(load.sentenceId());
            unknown -= load.newWords() * EXPECTED_REDUCTION;
        }
        return chosen;
    }

    static Set<Long> tooHard(List<ContentSentence> all, Map<Long, List<Span>> newWords) {
        return tooHard(all.stream().map(s -> new Load(s.getId(), wordCount(s.getText()),
                newWords.getOrDefault(s.getId(), List.of()).size(), isComplete(s.getText()))).toList());
    }

    /** Easier versions of the requested sentences that are too hard; ones without a good rewrite are left out. */
    List<EasierSentenceView> easier(UUID userId, ContentItem item, Learner learner, List<Long> sentenceIds) {
        CefrLevel level = CefrLevel.valueOf(learner.level());
        List<ContentSentence> all = sentences.findByContentItemIdOrderByPositionAsc(item.getId());
        Map<Long, List<Span>> newSpans = knownWords.newWordSpans(userId, level, item.getId());
        Set<Long> tooHard = tooHard(all, newSpans);

        Set<String> newHere = new HashSet<>();
        Set<String> knownHere = new HashSet<>();
        List<HardSentence> hard = new ArrayList<>();
        for (ContentSentence s : all) {
            List<String> words = newSpans.getOrDefault(s.getId(), List.of()).stream()
                    .map(w -> s.getText().substring(w.start(), w.end())).distinct().toList();
            words.forEach(w -> newHere.addAll(NewWordFinder.words(w)));
            knownHere.addAll(NewWordFinder.words(s.getText()));
            if (tooHard.contains(s.getId()) && sentenceIds.contains(s.getId())) {
                hard.add(new HardSentence(s.getId(), s.getText(), words));
            }
        }
        knownHere.removeAll(newHere);

        List<Easier> easier = simplifier.simplify(item.getOriginalLang(), learner.level(), item.getTitle(), hard,
                texts -> {
                    Map<Long, List<String>> words = new HashMap<>();
                    finder.find(userId, level, item.getOriginalLang(), texts, knownHere, newHere).forEach((id, spans) ->
                            words.put(id, spans.stream().map(w -> texts.get(id).substring(w.start(), w.end())).toList()));
                    return words;
                });
        Map<Long, String> texts = new HashMap<>();
        easier.forEach(e -> texts.put(e.sentenceId(), e.text()));
        Map<Long, List<Span>> left = finder.find(userId, level, item.getOriginalLang(), texts, knownHere, newHere);
        return easier.stream().map(e -> new EasierSentenceView(e.sentenceId(), e.text(),
                left.get(e.sentenceId()).stream().map(w -> new WordSpan(w.start(), w.end())).toList(), e.key())).toList();
    }

    /** Ends like a sentence, perhaps inside a closing quotation mark or bracket. */
    static boolean isComplete(String text) {
        return text.strip().matches("(?s).*[.!?…।॥][\\s»«”“\"')]*");
    }

    private static int wordCount(String text) {
        String stripped = text.strip();
        return stripped.isEmpty() ? 0 : stripped.split("\\s+").length;
    }
}
