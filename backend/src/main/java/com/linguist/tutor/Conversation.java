package com.linguist.tutor;

import java.time.Instant;
import java.util.UUID;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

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

    @Column(name = "created_at", nullable = false, insertable = false, updatable = false)
    private Instant createdAt;

    protected Conversation() {}

    public Conversation(UUID userId, Long contentItemId, String targetLang, String cefrLevel) {
        this.userId = userId;
        this.contentItemId = contentItemId;
        this.targetLang = targetLang;
        this.cefrLevel = cefrLevel;
    }

    public Long getId() { return id; }
    public UUID getUserId() { return userId; }
    public Long getContentItemId() { return contentItemId; }
    public String getTargetLang() { return targetLang; }
    public String getCefrLevel() { return cefrLevel; }
    public Instant getCreatedAt() { return createdAt; }

    /** The id used for the tutor's chat memory (ChatMemory.CONVERSATION_ID). */
    public String memoryId() {
        return "conversation-" + id;
    }
}
