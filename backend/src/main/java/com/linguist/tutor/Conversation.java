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

@Entity
@Table(name = "conversations")
public class Conversation {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "user_id", nullable = false)
    private UUID userId;

    @Column(name = "content_item_id")
    private Long contentItemId;

    @Column(name = "target_lang", nullable = false)
    private String targetLang;

    @Column(name = "cefr_level", nullable = false)
    private String cefrLevel;

    @Enumerated(EnumType.STRING)
    @Column(name = "focus_category")
    private MistakeCategory focusCategory;

    @Column(name = "created_at", nullable = false, insertable = false, updatable = false)
    private Instant createdAt;

    protected Conversation() {}

    public Conversation(UUID userId, Long contentItemId, String targetLang, String cefrLevel) {
        this(userId, contentItemId, targetLang, cefrLevel, null);
    }

    /** focusCategory: a kind of mistake this chat practises (null = none). */
    public Conversation(UUID userId, Long contentItemId, String targetLang, String cefrLevel,
                        MistakeCategory focusCategory) {
        this.userId = userId;
        this.contentItemId = contentItemId;
        this.targetLang = targetLang;
        this.cefrLevel = cefrLevel;
        this.focusCategory = focusCategory;
    }

    public Long getId() { return id; }
    public UUID getUserId() { return userId; }
    public Long getContentItemId() { return contentItemId; }
    public String getTargetLang() { return targetLang; }
    public String getCefrLevel() { return cefrLevel; }
    public MistakeCategory getFocusCategory() { return focusCategory; }
    public Instant getCreatedAt() { return createdAt; }

    /** The id used for the tutor's chat memory (ChatMemory.CONVERSATION_ID). */
    public String memoryId() {
        return "conversation-" + id;
    }
}
