package com.linguist.vocab;

import java.time.Instant;
import java.util.UUID;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

/** Spaced-repetition state for one learner and one word. Scheduling is plain code (vocab package). */
@Entity
@Table(name = "vocabulary_progress")
public class VocabularyProgress {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "user_id", nullable = false)
    private UUID userId;

    @Column(name = "vocabulary_item_id", nullable = false)
    private Long vocabularyItemId;

    @Column(nullable = false)
    private float ease = 2.5f;

    @Column(name = "interval_days", nullable = false)
    private int intervalDays;

    @Column(nullable = false)
    private int repetitions;

    @Column(name = "due_at", nullable = false)
    private Instant dueAt;

    @Column(name = "last_reviewed_at")
    private Instant lastReviewedAt;

    /** Set by the database when the word is saved. */
    @Column(name = "created_at", nullable = false, insertable = false, updatable = false)
    private Instant createdAt;

    @Column(name = "source_content_item_id")
    private Long sourceContentItemId;

    @Column(name = "source_sentence_id")
    private Long sourceSentenceId;

    @Column(name = "surface_form")
    private String surfaceForm;

    @Column(name = "meaning_cache_key", columnDefinition = "bpchar(64)")
    private String meaningCacheKey;

    /** Short meaning from a lesson card, and the model that generated it. */
    @Column(name = "meaning")
    private String meaning;

    @Column(name = "meaning_model")
    private String meaningModel;

    protected VocabularyProgress() {}

    public VocabularyProgress(UUID userId, Long vocabularyItemId, Instant dueAt) {
        this.userId = userId;
        this.vocabularyItemId = vocabularyItemId;
        this.dueAt = dueAt;
    }

    /** A word saved from an article sentence, due now. meaningCacheKey: llm_cache row of its WordMeaning. */
    public VocabularyProgress(UUID userId, Long vocabularyItemId, Instant dueAt, Long sourceContentItemId,
                              Long sourceSentenceId, String surfaceForm, String meaningCacheKey) {
        this(userId, vocabularyItemId, dueAt);
        this.sourceContentItemId = sourceContentItemId;
        this.sourceSentenceId = sourceSentenceId;
        this.surfaceForm = surfaceForm;
        this.meaningCacheKey = meaningCacheKey;
    }

    /** A word saved from a lesson card: keeps the lesson's meaning and its model. */
    public static VocabularyProgress fromLesson(UUID userId, Long vocabularyItemId, Instant dueAt,
                                                Long sourceContentItemId, Long sourceSentenceId, String surfaceForm,
                                                String meaning, String meaningModel) {
        VocabularyProgress p = new VocabularyProgress(userId, vocabularyItemId, dueAt, sourceContentItemId,
                sourceSentenceId, surfaceForm, null);
        p.meaning = meaning;
        p.meaningModel = meaningModel;
        return p;
    }

    public Long getId() { return id; }
    public UUID getUserId() { return userId; }
    public Long getVocabularyItemId() { return vocabularyItemId; }
    public float getEase() { return ease; }
    public int getIntervalDays() { return intervalDays; }
    public int getRepetitions() { return repetitions; }
    public Instant getDueAt() { return dueAt; }
    public Instant getLastReviewedAt() { return lastReviewedAt; }
    public Instant getCreatedAt() { return createdAt; }
    public Long getSourceContentItemId() { return sourceContentItemId; }
    public Long getSourceSentenceId() { return sourceSentenceId; }
    public String getSurfaceForm() { return surfaceForm; }
    public String getMeaningCacheKey() { return meaningCacheKey; }
    public String getMeaning() { return meaning; }
    public String getMeaningModel() { return meaningModel; }

    public void recordReview(float ease, int intervalDays, int repetitions, Instant dueAt, Instant reviewedAt) {
        this.ease = ease;
        this.intervalDays = intervalDays;
        this.repetitions = repetitions;
        this.dueAt = dueAt;
        this.lastReviewedAt = reviewedAt;
    }
}
