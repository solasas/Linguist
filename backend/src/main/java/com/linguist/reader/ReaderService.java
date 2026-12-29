package com.linguist.reader;

import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Locale;
import java.util.Set;
import java.util.UUID;
import java.util.regex.Pattern;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.linguist.ai.AiBudget;
import com.linguist.ai.ExplainService;
import com.linguist.ai.ExplainService.Learner;
import com.linguist.ai.ReaderAiDtos.ArticleSummary;
import com.linguist.ai.ReaderAiDtos.SentenceExplanation;
import com.linguist.ai.ReaderAiDtos.WordMeaning;
import com.linguist.config.InvalidRequestException;
import com.linguist.config.ResourceNotFoundException;
import com.linguist.content.ArticleViewRepository;
import com.linguist.content.ContentItem;
import com.linguist.content.ContentItemRepository;
import com.linguist.content.ContentSentence;
import com.linguist.content.ContentSentenceRepository;
import com.linguist.content.ContentStatus;
import com.linguist.content.FeedService;
import com.linguist.profile.CefrLevel;
import com.linguist.profile.ProfileService;
import com.linguist.vocab.KnownWords;
import com.linguist.vocab.NounGenders;
import com.linguist.vocab.TapPredictor;
import com.linguist.vocab.TapPredictor.LikelyTap;
import com.linguist.profile.ProfileService.ReadingPreferences;
import com.linguist.ai.SentenceSimplifier;
import com.linguist.reader.ReaderDtos.ArticleView;
import com.linguist.reader.ReaderDtos.EasierSentenceView;
import com.linguist.reader.ReaderDtos.PreloadWord;
import com.linguist.reader.ReaderDtos.ReadingRequest;
import com.linguist.reader.ReaderDtos.SentenceView;
import com.linguist.reader.ReaderDtos.WordSpan;
import com.linguist.reader.ReaderDtos.SourceView;
import com.linguist.reader.ReaderDtos.WordRequest;

/** Article reader: loads articles and sentences, then asks ExplainService (no entities cross into ai). */
@Service
public class ReaderService {

    /** Articles with sentences; INGESTED/FAILED ones are not readable yet. */
    static final Set<ContentStatus> READABLE = Set.of(ContentStatus.ENRICHED, ContentStatus.READY);
    public static final String DEFAULT_LEVEL = "B1";

    private final ContentItemRepository items;
    private final ContentSentenceRepository sentences;
    private final ProfileService profiles;
    private final ExplainService explain;
    private final ArticleViewRepository views;
    private final KnownWords knownWords;
    private final EasierReading easierReading;
    private final SentenceSimplifier simplifier;
    private final FeedService feed;
    private final TapPredictor predictor;
    private final ReadingLog readingLog;
    private final AiBudget budget;
    private final NounGenders nounGenders;
    private final int preloadWords;

    public ReaderService(ContentItemRepository items, ContentSentenceRepository sentences,
                         ProfileService profiles, ExplainService explain, ArticleViewRepository views,
                         KnownWords knownWords, EasierReading easierReading, SentenceSimplifier simplifier,
                         FeedService feed, TapPredictor predictor, ReadingLog readingLog, AiBudget budget,
                         NounGenders nounGenders,
                         @Value("${linguist.reader.preload-words}") int preloadWords) {
        this.predictor = predictor;
        this.readingLog = readingLog;
        this.budget = budget;
        this.nounGenders = nounGenders;
        this.preloadWords = preloadWords;
        this.feed = feed;
        this.easierReading = easierReading;
        this.simplifier = simplifier;
        this.views = views;
        this.knownWords = knownWords;
        this.items = items;
        this.sentences = sentences;
        this.profiles = profiles;
        this.explain = explain;
    }

    /**
     * Loads the article and records that the learner opened it (the feed then leaves it out). Each sentence lists
     * the words the learner will probably look up: by the trained model (TapPredictor), or, while there is none, the
     * words that are probably new to them (KnownWords). Which sentences are too hard always follows KnownWords.
     */
    @Transactional
    public ArticleView article(UUID userId, long id) {
        ContentItem item = readable(id);
        views.record(userId, id);
        CefrLevel level = CefrLevel.valueOf(learner(userId, item).level());
        Map<Long, List<KnownWords.Span>> newWords = knownWords.newWordSpans(userId, level, id);
        List<ContentSentence> all = sentences.findByContentItemIdOrderByPositionAsc(id);
        Set<Long> tooHard = EasierReading.tooHard(all, newWords);
        Map<Long, List<LikelyTap>> marked = predictor.predict(userId, level, item.getOriginalLang(), id)
                .map(likely -> likely.stream().collect(Collectors.groupingBy(LikelyTap::sentenceId)))
                .orElseGet(() -> asLikelyTaps(newWords));
        List<PreloadWord> preload = budget.allowsPreloading(userId) ? preload(all, marked, tooHard, preloadWords) : List.of();
        return new ArticleView(item.getId(), item.getTitle(), item.getUrl(), item.getOriginalLang(),
                new SourceView(item.getSource().getId(), item.getSource().getName()),
                item.getPublishedAt(), item.getCefrEstimate(), feed.readingMinutes(id),
                all.stream()
                        .map(s -> new SentenceView(s.getId(), s.getPosition(), s.getText(),
                                marked.getOrDefault(s.getId(), List.of()).stream()
                                        .map(w -> new WordSpan(w.span().start(), w.span().end())).toList(),
                                tooHard.contains(s.getId())))
                        .toList(), preload);
    }

    /** The rule says new or not new, so every new word has the same chance. */
    private static Map<Long, List<LikelyTap>> asLikelyTaps(Map<Long, List<KnownWords.Span>> newWords) {
        Map<Long, List<LikelyTap>> result = new HashMap<>();
        newWords.forEach((id, spans) -> result.put(id, spans.stream().map(s -> new LikelyTap(id, s, 1)).toList()));
        return result;
    }

    /**
     * The marked words to explain in advance: most likely first, then in reading order, each word once. Too-hard
     * sentences are left out, because the learner sees their easier version, which has other words.
     */
    static List<PreloadWord> preload(List<ContentSentence> all, Map<Long, List<LikelyTap>> marked, Set<Long> tooHard,
                                     int limit) {
        record Candidate(PreloadWord word, double chance) {}
        Set<String> seen = new HashSet<>();
        return all.stream().filter(s -> !tooHard.contains(s.getId()))
                .flatMap(s -> marked.getOrDefault(s.getId(), List.of()).stream().map(w -> new Candidate(
                        new PreloadWord(s.getId(), s.getText().substring(w.span().start(), w.span().end())), w.chance())))
                .filter(c -> seen.add(c.word().surfaceForm().toLowerCase(Locale.ROOT)))
                .sorted(Comparator.comparingDouble(Candidate::chance).reversed())
                .limit(limit).map(Candidate::word).toList();
    }

    /** Records what the learner saw and tapped, if they share it (ReadingLog). */
    public void recordReading(UUID userId, long articleId, ReadingRequest request) {
        ContentItem item = readable(articleId);
        readingLog.record(userId, articleId, learner(userId, item).level(), request.seenSentenceIds(), request.taps());
    }

    /** Easier versions of these sentences for this learner (EasierReading). */
    public List<EasierSentenceView> easier(UUID userId, long articleId, List<Long> sentenceIds) {
        ContentItem item = readable(articleId);
        return easierReading.easier(userId, item, learner(userId, item), sentenceIds);
    }

    /** The sentence as the learner sees it: the original, or the easier version easierKey stands for. */
    public String shownText(ContentSentence sentence, String easierKey) {
        if (easierKey == null) {
            return sentence.getText();
        }
        String easier = simplifier.find(easierKey, sentence.getId());
        if (easier == null) {
            throw new ResourceNotFoundException("No such easier version of sentence " + sentence.getId());
        }
        return easier;
    }

    public SentenceExplanation explainSentence(UUID userId, long articleId, long sentenceId) {
        ContentItem item = readable(articleId);
        List<ContentSentence> all = sentences.findByContentItemIdOrderByPositionAsc(articleId);
        int index = indexOf(all, sentenceId, articleId);
        String previous = index > 0 ? all.get(index - 1).getText() : "";
        String next = index < all.size() - 1 ? all.get(index + 1).getText() : "";
        return explain.explainSentence(new ExplainService.SentenceInput(articleId, item.getOriginalLang(),
                sentenceId, all.get(index).getText(), previous, next), learner(userId, item));
    }

    public WordMeaning word(UUID userId, long articleId, WordRequest request) {
        ContentItem item = readable(articleId);
        List<ContentSentence> all = sentences.findByContentItemIdOrderByPositionAsc(articleId);
        String sentence = shownText(all.get(indexOf(all, request.sentenceId(), articleId)), request.easierKey());
        String surfaceForm = request.surfaceForm().strip();
        if (!containsWord(sentence, surfaceForm)) {
            throw new InvalidRequestException("'" + surfaceForm + "' does not occur in sentence " + request.sentenceId());
        }
        return nounGenders.apply(item.getOriginalLang(), explain.wordMeaning(new ExplainService.WordInput(articleId,
                item.getOriginalLang(), request.sentenceId(), sentence, surfaceForm), learner(userId, item)));
    }

    public ArticleSummary summary(UUID userId, long articleId) {
        ContentItem item = readable(articleId);
        String text = sentences.findByContentItemIdOrderByPositionAsc(articleId).stream()
                .map(ContentSentence::getText).collect(Collectors.joining(" "));
        return explain.summarize(new ExplainService.ArticleInput(articleId, item.getOriginalLang(),
                item.getTitle(), text), learner(userId, item));
    }

    /** Whole-word, case-insensitive match (so "Bahn" is not found inside "Bahnhof"). Marks count as part of a word: Hindi vowel signs. */
    public static boolean containsWord(String sentence, String word) {
        if (word.isEmpty()) return false;
        Pattern p = Pattern.compile("(?<![\\p{L}\\p{M}\\p{N}])" + Pattern.quote(word) + "(?![\\p{L}\\p{M}\\p{N}])",
                Pattern.CASE_INSENSITIVE | Pattern.UNICODE_CASE);
        return p.matcher(sentence).find();
    }

    /** The learner's level in the article's language; else the article's estimate; else B1. */
    public Learner learner(UUID userId, ContentItem item) {
        ReadingPreferences prefs = profiles.readingPreferences(userId, item.getOriginalLang());
        String level = prefs.level() != null ? prefs.level().name()
                : item.getCefrEstimate() != null ? item.getCefrEstimate() : DEFAULT_LEVEL;
        return new Learner(prefs.explanationLanguage(), level.toUpperCase(Locale.ROOT));
    }

    /** An article with sentences (ENRICHED or READY); 404 otherwise. */
    public ContentItem readable(long id) {
        return items.findById(id).filter(i -> READABLE.contains(i.getStatus()))
                .orElseThrow(() -> new ResourceNotFoundException("Article " + id + " not found"));
    }

    private static int indexOf(List<ContentSentence> all, long sentenceId, long articleId) {
        for (int i = 0; i < all.size(); i++) {
            if (all.get(i).getId() == sentenceId) return i;
        }
        throw new ResourceNotFoundException("Sentence " + sentenceId + " not found in article " + articleId);
    }
}
