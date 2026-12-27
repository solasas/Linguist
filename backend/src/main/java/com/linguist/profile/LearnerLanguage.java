package com.linguist.profile;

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

import org.hibernate.annotations.CreationTimestamp;

/** A language the learner studies, with their CEFR level in it. */
@Entity
@Table(name = "learner_languages")
public class LearnerLanguage {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "user_id", nullable = false)
    private UUID userId;

    @Column(name = "target_lang", nullable = false)
    private String targetLang;

    @Enumerated(EnumType.STRING)
    @Column(name = "cefr_level", nullable = false)
    private CefrLevel cefrLevel;

    @CreationTimestamp
    @Column(name = "created_at", nullable = false, updatable = false)
    private Instant createdAt;

    /** When the learner last switched to this language; null if they never did. */
    @Column(name = "selected_at")
    private Instant selectedAt;

    protected LearnerLanguage() {}

    public LearnerLanguage(UUID userId, String targetLang, CefrLevel cefrLevel) {
        this.userId = userId;
        this.targetLang = targetLang;
        this.cefrLevel = cefrLevel;
    }

    public Long getId() { return id; }
    public UUID getUserId() { return userId; }
    public String getTargetLang() { return targetLang; }
    public CefrLevel getCefrLevel() { return cefrLevel; }
    public Instant getCreatedAt() { return createdAt; }

    public void select(Instant now) { this.selectedAt = now; }
    public void setCefrLevel(CefrLevel cefrLevel) { this.cefrLevel = cefrLevel; }
}
