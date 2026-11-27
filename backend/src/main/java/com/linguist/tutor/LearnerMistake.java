package com.linguist.tutor;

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

import com.linguist.ai.TutorDtos.MistakeCategory;

/** A correction the tutor made; the 5 most recent ones go into the next tutor prompt. */
@Entity
@Table(name = "learner_mistakes")
public class LearnerMistake {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "user_id", nullable = false)
    private UUID userId;

    @Column(nullable = false)
    private String lang;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private MistakeCategory category;

    @Column(nullable = false)
    private String original;

    @Column(nullable = false)
    private String corrected;

    @Column(nullable = false)
    private String explanation;

    @Column(nullable = false)
    private String model;

    @Column(name = "created_at", nullable = false, insertable = false, updatable = false)
    private Instant createdAt;

    protected LearnerMistake() {}

    public LearnerMistake(UUID userId, String lang, MistakeCategory category, String original, String corrected,
                          String explanation, String model) {
        this.userId = userId;
        this.lang = lang;
        this.category = category;
        this.original = original;
        this.corrected = corrected;
        this.explanation = explanation;
        this.model = model;
    }

    public MistakeCategory getCategory() { return category; }
    public String getOriginal() { return original; }
    public String getCorrected() { return corrected; }
    public String getLang() { return lang; }
    public String getModel() { return model; }
}
