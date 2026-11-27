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

import com.linguist.ai.LessonDtos.Lesson;

/** A generated lesson (table lessons); payload is the validated LLM output as jsonb. */
@Entity
@Table(name = "lessons")
public class LessonEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "user_id", nullable = false)
    private UUID userId;

    @Column(name = "content_item_id", nullable = false)
    private Long contentItemId;

    @Column(name = "target_lang", nullable = false)
    private String targetLang;

    @Column(name = "cefr_level", nullable = false)
    private String cefrLevel;

    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "payload", nullable = false, columnDefinition = "jsonb")
    private Lesson payload;

    @Column(nullable = false)
    private String model;

    @CreationTimestamp
    @Column(name = "created_at", nullable = false, updatable = false)
    private Instant createdAt;

    protected LessonEntity() {}

    public LessonEntity(UUID userId, Long contentItemId, String targetLang, String cefrLevel, Lesson payload,
                        String model) {
        this.userId = userId;
        this.contentItemId = contentItemId;
        this.targetLang = targetLang;
        this.cefrLevel = cefrLevel;
        this.payload = payload;
        this.model = model;
    }

    public Long getId() { return id; }
    public UUID getUserId() { return userId; }
    public Long getContentItemId() { return contentItemId; }
    public String getTargetLang() { return targetLang; }
    public String getCefrLevel() { return cefrLevel; }
    public Lesson getPayload() { return payload; }
    public String getModel() { return model; }
    public Instant getCreatedAt() { return createdAt; }
}
