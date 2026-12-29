package com.linguist.profile;

import java.time.Instant;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;

/** interest_embedding is not mapped; it is written by a native query in LearnerProfileRepository. */
@Entity
@Table(name = "learner_profiles")
public class LearnerProfile {

    @Id
    @Column(name = "user_id")
    private UUID userId;

    @Column(name = "explanation_lang", nullable = false)
    private String explanationLang;

    @Column(name = "interface_lang", nullable = false)
    private String interfaceLang;

    @JdbcTypeCode(SqlTypes.ARRAY)
    @Column(name = "interests", nullable = false, columnDefinition = "text[]")
    private List<String> interests = new ArrayList<>();

    @Column(name = "daily_goal_minutes", nullable = false)
    private int dailyGoalMinutes;

    @Column(name = "display_name")
    private String displayName;

    @Column(name = "share_taps_since")
    private Instant shareTapsSince;

    @Column(name = "embedding_model", insertable = false, updatable = false)
    private String embeddingModel;

    protected LearnerProfile() {}

    public LearnerProfile(UUID userId) {
        this.userId = userId;
    }

    public UUID getUserId() { return userId; }
    public String getExplanationLang() { return explanationLang; }
    public String getInterfaceLang() { return interfaceLang; }
    public List<String> getInterests() { return interests; }
    public int getDailyGoalMinutes() { return dailyGoalMinutes; }
    public String getEmbeddingModel() { return embeddingModel; }
    public String getDisplayName() { return displayName; }

    /** When the learner agreed to have their taps recorded for predictions; null = not agreed. */
    public Instant getShareTapsSince() { return shareTapsSince; }

    public void shareTaps(boolean share, Instant now) {
        this.shareTapsSince = !share ? null : shareTapsSince == null ? now : shareTapsSince;
    }

    /** null or blank clears it. */
    public void setDisplayName(String name) {
        this.displayName = name == null || name.isBlank() ? null : name.strip().replaceAll("\\s+", " ");
    }

    public void update(String explanationLang, String interfaceLang, List<String> interests, int dailyGoalMinutes) {
        this.explanationLang = explanationLang;
        this.interfaceLang = interfaceLang;
        this.interests = new ArrayList<>(interests);
        this.dailyGoalMinutes = dailyGoalMinutes;
    }
}
