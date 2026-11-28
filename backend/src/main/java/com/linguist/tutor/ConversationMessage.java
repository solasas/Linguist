package com.linguist.tutor;

import java.time.Instant;
import java.util.List;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;

import com.linguist.ai.TutorDtos.Correction;

/** One message on the chat screen. corrections: only on learner messages; model: who generated it. */
@Entity
@Table(name = "conversation_messages")
public class ConversationMessage {

    public enum Role { LEARNER, TUTOR }

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "conversation_id", nullable = false)
    private Long conversationId;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private Role role;

    @Column(nullable = false)
    private String text;

    @JdbcTypeCode(SqlTypes.JSON)
    @Column(columnDefinition = "jsonb")
    private List<Correction> corrections;

    @Column(name = "follow_up")
    private String followUp;

    /** TUTOR rows: reply and follow-up in the learner's explanation language (null on older rows). */
    private String translation;

    private String model;

    @Column(name = "created_at", nullable = false, insertable = false, updatable = false)
    private Instant createdAt;

    protected ConversationMessage() {}

    private ConversationMessage(Long conversationId, Role role, String text, List<Correction> corrections,
                                String followUp, String model) {
        this.conversationId = conversationId;
        this.role = role;
        this.text = text;
        this.corrections = corrections;
        this.followUp = followUp;
        this.model = model;
    }

    public static ConversationMessage learner(Long conversationId, String text, List<Correction> corrections,
                                              String model) {
        return new ConversationMessage(conversationId, Role.LEARNER, text, corrections, null, model);
    }

    public static ConversationMessage tutor(Long conversationId, String text, String followUp, String translation,
                                            String model) {
        ConversationMessage m = new ConversationMessage(conversationId, Role.TUTOR, text, null, followUp, model);
        m.translation = translation;
        return m;
    }

    public Long getId() { return id; }
    public Long getConversationId() { return conversationId; }
    public Role getRole() { return role; }
    public String getText() { return text; }
    public List<Correction> getCorrections() { return corrections; }
    public String getFollowUp() { return followUp; }
    public String getTranslation() { return translation; }
    public String getModel() { return model; }
    public Instant getCreatedAt() { return createdAt; }
}
