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

    protected VocabularyProgress() {}

    public VocabularyProgress(UUID userId, Long vocabularyItemId, Instant dueAt) {
        this.userId = userId;
        this.vocabularyItemId = vocabularyItemId;
        this.dueAt = dueAt;
    }

    public Long getId() { return id; }
    public UUID getUserId() { return userId; }
    public Long getVocabularyItemId() { return vocabularyItemId; }
    public float getEase() { return ease; }
    public int getIntervalDays() { return intervalDays; }
    public int getRepetitions() { return repetitions; }
    public Instant getDueAt() { return dueAt; }
    public Instant getLastReviewedAt() { return lastReviewedAt; }

    public void recordReview(float ease, int intervalDays, int repetitions, Instant dueAt, Instant reviewedAt) {
        this.ease = ease;
        this.intervalDays = intervalDays;
        this.repetitions = repetitions;
        this.dueAt = dueAt;
        this.lastReviewedAt = reviewedAt;
    }
}
