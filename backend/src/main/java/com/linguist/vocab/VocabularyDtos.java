package com.linguist.vocab;

import java.time.Instant;
import java.util.List;

import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Positive;
import jakarta.validation.constraints.Size;

import com.linguist.ai.ReaderAiDtos.WordMeaning;

public final class VocabularyDtos {

    private VocabularyDtos() {}

    /**
     * POST /api/vocabulary. surfaceForm: the word as written in the sentence (finds the cached meaning).
     * vocabularyItemId is optional: without it the server uses the pipeline's item for that word form in the
     * article, else the item with lemma (the lemma the reader showed) in the article's language.
     * easierKey: set when the word is from the easier version of the sentence. Also the body of POST /api/vocabulary/known.
     */
    public record SaveWordRequest(
            @NotNull @Positive Long sourceContentItemId,
            @NotNull @Positive Long sentenceId,
            @NotBlank @Size(max = 100) String surfaceForm,
            @Positive Long vocabularyItemId,
            @Size(max = 100) String lemma,
            @Pattern(regexp = "[0-9a-f]{64}") String easierKey) {}

    /** POST /api/vocabulary/{id}/review: 0–5 (SM-2). */
    public record ReviewRequest(@NotNull @Min(0) @Max(5) Integer grade) {}

    public enum Status { DUE, ALL }

    /** GET /api/vocabulary. dueCount: words due now (whatever the status filter). */
    public record VocabularyList(List<VocabularyWord> words, long dueCount) {}

    /**
     * A saved word. sourceTitle: the title of the article it was saved from; sentence: the source sentence (null if the article was re-processed since); meaning:
     * the WordMeaning shown when it was saved from the reader (null if not cached); meaningText: the short
     * meaning of a word saved from a lesson card. savedAt: when it was saved; nextReview: the interval each review
     * button would give.
     */
    public record VocabularyWord(long id, long vocabularyItemId, String language, String lemma, String partOfSpeech,
                                 String surfaceForm, Long sourceContentItemId, String sourceTitle, Long sentenceId,
                                 String sentence,
                                 WordMeaning meaning, String meaningText, double ease, int intervalDays, int repetitions,
                                 Instant dueAt, Instant lastReviewedAt, boolean due, Instant savedAt,
                                 NextReview nextReview) {}

    /**
     * Days until the word comes back for each review button, as computed by Sm2Scheduler:
     * again = grade 1, hard = 3, good = 4, easy = 5.
     */
    public record NextReview(int againDays, int hardDays, int goodDays, int easyDays) {}

    /** The new schedule after a review. */
    public record ReviewResult(long id, int grade, double ease, int intervalDays, int repetitions, Instant dueAt,
                               Instant lastReviewedAt) {}
}
