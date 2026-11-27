package com.linguist.progress;

import java.time.Instant;
import java.util.UUID;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

/** Time the learner spent in one activity; ended_at is null while it is open. */
@Entity
@Table(name = "learning_sessions")
public class LearningSession {

    public enum Kind { READING, LESSON, REVIEW, CHAT }

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "user_id", nullable = false)
    private UUID userId;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private Kind kind;

    @Column(name = "started_at", nullable = false)
    private Instant startedAt;

    @Column(name = "ended_at")
    private Instant endedAt;

    protected LearningSession() {}

    public LearningSession(UUID userId, Kind kind, Instant startedAt) {
        this.userId = userId;
        this.kind = kind;
        this.startedAt = startedAt;
    }

    /** Ends the session once; later calls keep the first end time. */
    public void end(Instant at) {
        if (endedAt == null) {
            endedAt = at.isBefore(startedAt) ? startedAt : at;
        }
    }

    public Long getId() { return id; }
    public UUID getUserId() { return userId; }
    public Kind getKind() { return kind; }
    public Instant getStartedAt() { return startedAt; }
    public Instant getEndedAt() { return endedAt; }
}
