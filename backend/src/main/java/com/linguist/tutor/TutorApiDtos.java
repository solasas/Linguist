package com.linguist.tutor;

import java.time.Instant;
import java.util.List;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Positive;
import jakarta.validation.constraints.Size;

import com.linguist.ai.TutorDtos.Correction;
import com.linguist.ai.TutorDtos.MistakeCategory;

public final class TutorApiDtos {

    private TutorApiDtos() {}

    /**
     * POST /api/conversations: contentItemId null = free conversation in the learner's first target language;
     * focusCategory (free conversations only): practise one kind of mistake, e.g. from the Progress tab.
     */
    public record StartRequest(@Positive Long contentItemId, MistakeCategory focusCategory) {}

    /** POST /api/conversations/{id}/messages */
    public record MessageRequest(@NotBlank @Size(max = 1000) String text) {}

    /** A conversation and its messages so far (with an article: the tutor's opening question). */
    public record ConversationView(long id, Long contentItemId, String articleTitle, String focusCategory,
                                   String targetLanguage, String cefrLevel, Instant createdAt,
                                   List<MessageView> messages) {}

    /**
     * role LEARNER: text + corrections (may be empty); role TUTOR: text (reply) + followUp, and translation
     * (both in the learner's explanation language; null on messages from before translations existed).
     */
    public record MessageView(long id, String role, String text, List<Correction> corrections, String followUp,
                              String translation, Instant createdAt) {}

    /** POST /api/conversations/{id}/help: an answer the learner could give to the tutor's last message. */
    public record HintView(String answer, String translation) {}

    /** POST /api/conversations/{id}/simpler: the tutor's last message in easier words. */
    public record SimplerView(long messageId, String text, String translation) {}

    /** One exchange: the learner's message with its corrections, and the tutor's answer. */
    public record TurnResult(MessageView learner, MessageView tutor) {}
}
