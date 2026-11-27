package com.linguist.lesson;

import java.time.Instant;
import java.util.UUID;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;

import com.linguist.lesson.LessonDtos.Answers;

/** One graded try at a lesson (table lesson_attempts). */
@Entity
@Table(name = "lesson_attempts")
public class LessonAttempt {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "lesson_id", nullable = false)
    private Long lessonId;

    @Column(name = "user_id", nullable = false)
    private UUID userId;

    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "answers", nullable = false, columnDefinition = "jsonb")
    private Answers answers;

    @Column(nullable = false)
    private float score;

    @CreationTimestamp
    @Column(name = "completed_at", nullable = false, updatable = false)
    private Instant completedAt;

    protected LessonAttempt() {}

    public LessonAttempt(Long lessonId, UUID userId, Answers answers, float score) {
        this.lessonId = lessonId;
        this.userId = userId;
        this.answers = answers;
        this.score = score;
    }

    public Long getId() { return id; }
    public Long getLessonId() { return lessonId; }
    public UUID getUserId() { return userId; }
    public Answers getAnswers() { return answers; }
    public float getScore() { return score; }
    public Instant getCompletedAt() { return completedAt; }
}
