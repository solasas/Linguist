package com.linguist.vocab;

import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;

import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.linguist.ai.ExplainService;
import com.linguist.ai.LessonValidator;
import com.linguist.ai.ReaderAiDtos.WordMeaning;
import com.linguist.config.ConflictException;
import com.linguist.config.InvalidRequestException;
import com.linguist.config.ResourceNotFoundException;
import com.linguist.config.UnprocessableException;
import com.linguist.content.ContentItem;
import com.linguist.content.ContentSentence;
import com.linguist.content.ContentSentenceRepository;
import com.linguist.reader.ReaderService;
import com.linguist.vocab.VocabularyDtos.ReviewResult;
import com.linguist.vocab.VocabularyDtos.SaveWordRequest;
import com.linguist.vocab.VocabularyDtos.Status;
import com.linguist.vocab.VocabularyDtos.VocabularyList;
import com.linguist.vocab.VocabularyDtos.NextReview;
import com.linguist.vocab.VocabularyDtos.VocabularyWord;
import com.linguist.vocab.VocabularyProgressRepository.SavedWordRow;

/** The learner's saved words (vocabulary_progress) and their reviews. Scheduling: {@link Sm2Scheduler}. */
@Service
public class VocabularyService {

    private final ReaderService reader;
    private final ExplainService explain;
    private final ContentSentenceRepository sentences;
    private final ContentVocabularyRepository articleWords;
    private final VocabularyItemRepository items;
    private final VocabularyProgressRepository progress;
    private final NounGenders nounGenders;
    private final Sm2Scheduler scheduler = new Sm2Scheduler();

    public VocabularyService(ReaderService reader, ExplainService explain, ContentSentenceRepository sentences,
                             ContentVocabularyRepository articleWords, VocabularyItemRepository items,
                             VocabularyProgressRepository progress, NounGenders nounGenders) {
        this.reader = reader;
        this.explain = explain;
        this.sentences = sentences;
        this.articleWords = articleWords;
        this.items = items;
        this.progress = progress;
        this.nounGenders = nounGenders;
    }

    /**
     * Saves a word from an article sentence for review, due now, with a link to the meaning the reader showed.
     * 404: unknown article, sentence or vocabularyItemId; 400: word not in the sentence, or an item in another
     * language; 409: already saved; 422: no vocabulary item for the word (stop words, names, numbers).
     */
    public VocabularyWord save(UUID userId, SaveWordRequest request) {
        Picked picked = pick(request);
        ContentItem article = picked.article();
        VocabularyItem item = picked.item();
        String surfaceForm = picked.surfaceForm();
        // The word may not be in the original sentence when it was saved from the easier version: link none then.
        ContentSentence source = request.easierKey() == null ? picked.sentence() : null;
        Long sourceId = source == null ? null : source.getId();
        if (progress.findByUserIdAndVocabularyItemId(userId, item.getId()).isPresent()) {
            throw conflict(item);
        }

        // The same key ReaderService.word -> ExplainService.wordMeaning used when the learner looked the word up.
        String meaningKey = explain.wordMeaningKey(new ExplainService.WordInput(article.getId(),
                article.getOriginalLang(), picked.sentence().getId(), picked.shownText(), surfaceForm),
                reader.learner(userId, article));
        try {
            VocabularyProgress saved = progress.saveAndFlush(new VocabularyProgress(userId, item.getId(), Instant.now(),
                    article.getId(), sourceId, surfaceForm, meaningKey));
            WordMeaning meaning = nounGenders.apply(item.getLang(),
                    explain.cachedWordMeanings(List.of(meaningKey)).get(meaningKey));
            return new VocabularyWord(saved.getId(), item.getId(), item.getLang(), item.getLemma(), item.getPos(),
                    surfaceForm, article.getId(), article.getTitle(), sourceId,
                    source == null ? null : source.getText(), meaning, null,
                    saved.getEase(),
                    saved.getIntervalDays(), saved.getRepetitions(), saved.getDueAt(), null, true, Instant.now(),
                    nextReview(saved.getEase(), saved.getIntervalDays(), saved.getRepetitions()));
        } catch (DataIntegrityViolationException ex) { // saved by a parallel request
            throw conflict(item);
        }
    }

    private record Picked(ContentItem article, ContentSentence sentence, String shownText, String surfaceForm,
                          VocabularyItem item) {}

    private Picked pick(SaveWordRequest request) {
        ContentItem article = reader.readable(request.sourceContentItemId());
        ContentSentence sentence = sentences.findById(request.sentenceId())
                .filter(s -> s.getContentItemId().equals(article.getId()))
                .orElseThrow(() -> new ResourceNotFoundException(
                        "Sentence " + request.sentenceId() + " not found in article " + article.getId()));
        String shown = reader.shownText(sentence, request.easierKey());
        String surfaceForm = request.surfaceForm().strip();
        if (!ReaderService.containsWord(shown, surfaceForm)) {
            throw new InvalidRequestException("'" + surfaceForm + "' does not occur in sentence " + sentence.getId());
        }
        return new Picked(article, sentence, shown, surfaceForm, item(request, article, surfaceForm));
    }

    /**
     * The learner says they know this word: it is scheduled like a learned word (KnownWords counts it as known from
     * now on) and comes back once after that interval to confirm. Errors as in {@link #save}, except 409.
     */
    @Transactional
    public void markKnown(UUID userId, SaveWordRequest request) {
        Picked picked = pick(request);
        Instant now = Instant.now();
        VocabularyProgress word = progress.findByUserIdAndVocabularyItemId(userId, picked.item().getId())
                .orElseGet(() -> new VocabularyProgress(userId, picked.item().getId(), now, picked.article().getId(),
                        request.easierKey() == null ? picked.sentence().getId() : null, picked.surfaceForm(), null));
        if (word.getIntervalDays() < KnownWords.LEARNED_INTERVAL_DAYS) {
            word.recordReview(word.getEase(), KnownWords.LEARNED_INTERVAL_DAYS, Math.max(word.getRepetitions(), 3),
                    now.plus(KnownWords.LEARNED_INTERVAL_DAYS, ChronoUnit.DAYS), word.getLastReviewedAt());
        }
        progress.save(word);
    }

    /**
     * Saves a word from a lesson card: the pipeline's vocabulary item for the lemma in the article's language,
     * with the article sentence the card quotes (else where the pipeline first linked the word) and the card's
     * meaning. 409: already saved; 422: no vocabulary item for that lemma.
     */
    public VocabularyWord saveFromLesson(UUID userId, long articleId, String lemma, String sentenceFromArticle,
                                         String meaning, String model) {
        ContentItem article = reader.readable(articleId);
        VocabularyItem item = lemmaCandidates(lemma).stream()
                .map(l -> items.findByLangAndLemma(article.getOriginalLang(), l))
                .flatMap(Optional::stream).findFirst()
                .orElseThrow(() -> new UnprocessableException("'" + lemma + "' is not in the vocabulary list"));
        if (progress.findByUserIdAndVocabularyItemId(userId, item.getId()).isPresent()) {
            throw conflict(item);
        }
        var occurrence = articleWords.findOccurrence(articleId, item.getId());
        List<ContentSentence> all = sentences.findByContentItemIdOrderByPositionAsc(articleId);
        ContentSentence sentence = all.stream()
                .filter(s -> sentenceFromArticle != null && LessonValidator.appearsIn(sentenceFromArticle, s.getText()))
                .findFirst()
                .or(() -> occurrence.flatMap(o -> all.stream().filter(s -> s.getId().equals(o.getSentenceId())).findFirst()))
                .orElse(null);
        String surfaceForm = occurrence.map(ContentVocabularyRepository.Occurrence::getSurfaceForm)
                .filter(f -> sentence == null || ReaderService.containsWord(sentence.getText(), f))
                .orElse(lemma.strip());
        try {
            VocabularyProgress saved = progress.saveAndFlush(VocabularyProgress.fromLesson(userId, item.getId(),
                    Instant.now(), articleId, sentence == null ? null : sentence.getId(), surfaceForm, meaning, model));
            return new VocabularyWord(saved.getId(), item.getId(), item.getLang(), item.getLemma(), item.getPos(),
                    surfaceForm, articleId, article.getTitle(), sentence == null ? null : sentence.getId(),
                    sentence == null ? null : sentence.getText(), null, meaning, saved.getEase(),
                    saved.getIntervalDays(), saved.getRepetitions(), saved.getDueAt(), null, true, Instant.now(),
                    nextReview(saved.getEase(), saved.getIntervalDays(), saved.getRepetitions()));
        } catch (DataIntegrityViolationException ex) {
            throw conflict(item);
        }
    }

    /** "Kunde" → kunde; "der Preis" / "sich freuen" → also the last word. */
    static List<String> lemmaCandidates(String lemma) {
        String cleaned = lemma.strip();
        String last = cleaned.contains(" ") ? cleaned.substring(cleaned.lastIndexOf(' ') + 1) : cleaned;
        return last.equals(cleaned) ? List.of(cleaned) : List.of(cleaned, last);
    }

    /** status DUE: words due now, most overdue first; ALL: every saved word, newest first; lang null = every language. */
    @Transactional(readOnly = true)
    public VocabularyList list(UUID userId, Status status, String lang) {
        Instant now = Instant.now();
        return new VocabularyList(words(userId, status == Status.DUE, lang), progress.countDue(userId, lang, now));
    }

    /** Applies an SM-2 review (grade 0–5). 404 if the word is not the learner's. */
    @Transactional
    public ReviewResult review(UUID userId, long id, int grade) {
        VocabularyProgress word = progress.findByIdAndUserId(id, userId)
                .orElseThrow(() -> new ResourceNotFoundException("Vocabulary word " + id + " not found"));
        Instant now = Instant.now();
        Sm2Scheduler.Result result = scheduler.review(
                new Sm2Scheduler.State(word.getEase(), word.getIntervalDays(), word.getRepetitions()), grade, now);
        Sm2Scheduler.State next = result.state();
        word.recordReview((float) next.ease(), next.intervalDays(), next.repetitions(), result.dueAt(), now);
        progress.saveAndFlush(word);
        return new ReviewResult(id, grade, next.ease(), next.intervalDays(), next.repetitions(), result.dueAt(), now);
    }

    private List<VocabularyWord> words(UUID userId, boolean dueOnly, String lang) {
        Instant now = Instant.now();
        List<SavedWordRow> rows = progress.findWords(userId, dueOnly, lang, now);
        Map<String, WordMeaning> cached = explain.cachedWordMeanings(
                rows.stream().map(SavedWordRow::getMeaningCacheKey).filter(Objects::nonNull).distinct().toList());
        Map<String, WordMeaning> meanings = new HashMap<>();
        rows.stream().filter(r -> cached.containsKey(r.getMeaningCacheKey()))
                .collect(Collectors.groupingBy(SavedWordRow::getLanguage,
                        Collectors.toMap(SavedWordRow::getMeaningCacheKey, r -> cached.get(r.getMeaningCacheKey()), (x, y) -> x)))
                .forEach((language, found) -> meanings.putAll(nounGenders.applyAll(language, found)));
        return rows.stream().map(r -> new VocabularyWord(r.getId(), r.getVocabularyItemId(), r.getLanguage(),
                r.getLemma(), r.getPartOfSpeech(), r.getSurfaceForm(), r.getSourceContentItemId(), r.getSourceTitle(),
                r.getSentenceId(),
                r.getSentence(), meanings.get(r.getMeaningCacheKey()),
                r.getMeaningText(), r.getEase(), r.getIntervalDays(), r.getRepetitions(), r.getDueAt(), r.getLastReviewedAt(),
                !r.getDueAt().isAfter(now), r.getSavedAt(), nextReview(r.getEase(), r.getIntervalDays(), r.getRepetitions())))
                .toList();
    }

    /** What each review button would schedule from this state (plain SM-2, nothing stored). */
    NextReview nextReview(double ease, int intervalDays, int repetitions) {
        Sm2Scheduler.State state = new Sm2Scheduler.State(ease, intervalDays, repetitions);
        Instant now = Instant.now();
        return new NextReview(scheduler.review(state, 1, now).state().intervalDays(),
                scheduler.review(state, 3, now).state().intervalDays(),
                scheduler.review(state, 4, now).state().intervalDays(),
                scheduler.review(state, 5, now).state().intervalDays());
    }

    private VocabularyItem item(SaveWordRequest request, ContentItem article, String surfaceForm) {
        if (request.vocabularyItemId() != null) {
            VocabularyItem item = items.findById(request.vocabularyItemId()).orElseThrow(() ->
                    new ResourceNotFoundException("Vocabulary item " + request.vocabularyItemId() + " not found"));
            if (!item.getLang().equals(article.getOriginalLang())) {
                throw new InvalidRequestException("Vocabulary item " + item.getId() + " is '" + item.getLang()
                        + "', the article is '" + article.getOriginalLang() + "'");
            }
            return item;
        }
        return articleWords.findItemIdBySurfaceForm(article.getId(), surfaceForm)
                .flatMap(items::findById)
                .or(() -> request.lemma() == null || request.lemma().isBlank() ? Optional.empty()
                        : items.findByLangAndLemma(article.getOriginalLang(), request.lemma().strip()))
                .orElseThrow(() -> new UnprocessableException(
                        "'" + surfaceForm + "' is not in the vocabulary list (common words and names are skipped)"));
    }

    private static ConflictException conflict(VocabularyItem item) {
        return new ConflictException("'" + item.getLemma() + "' is already in your vocabulary");
    }
}
