package com.linguist.tutor;

import java.util.List;
import java.util.UUID;

import org.springframework.stereotype.Service;
import org.springframework.transaction.support.TransactionTemplate;

import com.linguist.ai.TutorAi;
import com.linguist.ai.TutorDtos.Correction;
import com.linguist.ai.TutorDtos.MistakeCategory;
import com.linguist.ai.TutorDtos.TutorTurn;
import com.linguist.config.InvalidRequestException;
import com.linguist.config.ResourceNotFoundException;
import com.linguist.config.UnprocessableException;
import com.linguist.content.ContentItem;
import com.linguist.content.ContentItemRepository;
import com.linguist.profile.ProfileService;
import com.linguist.reader.ReaderService;
import com.linguist.tutor.TutorApiDtos.ConversationView;
import com.linguist.tutor.TutorApiDtos.HintView;
import com.linguist.tutor.TutorApiDtos.SimplerView;
import com.linguist.tutor.TutorApiDtos.MessageView;
import com.linguist.tutor.TutorApiDtos.TurnResult;

/** Conversations with the text tutor. Model calls go through ai.TutorAi; storage happens here. */
@Service
public class TutorService {

    static final int RECENT_MISTAKES = 5;
    static final String FREE_TOPIC = "everyday life";

    private final ConversationRepository conversations;
    private final ConversationMessageRepository messages;
    private final LearnerMistakeRepository mistakes;
    private final ContentItemRepository items;
    private final ReaderService reader;
    private final ProfileService profiles;
    private final TutorAi tutor;
    private final TransactionTemplate tx;

    public TutorService(ConversationRepository conversations, ConversationMessageRepository messages,
                        LearnerMistakeRepository mistakes, ContentItemRepository items, ReaderService reader,
                        ProfileService profiles, TutorAi tutor, TransactionTemplate tx) {
        this.conversations = conversations;
        this.messages = messages;
        this.mistakes = mistakes;
        this.items = items;
        this.reader = reader;
        this.profiles = profiles;
        this.tutor = tutor;
        this.tx = tx;
    }

    /**
     * Starts a conversation. With an article: in the article's language at the learner's level, and the tutor
     * opens with a question about it (from the article summary). Without: in the learner's first target
     * language (400 before onboarding); with a focus the tutor opens with a practice question on it,
     * otherwise the learner speaks first.
     */
    public ConversationView start(UUID userId, Long contentItemId, MistakeCategory focus) {
        if (contentItemId != null && focus != null) {
            throw new InvalidRequestException("A conversation is about an article or practises a focus, not both");
        }
        Conversation conversation;
        ContentItem article = null;
        if (contentItemId != null) {
            article = reader.readable(contentItemId);
            var learner = reader.learner(userId, article);
            conversation = conversations.saveAndFlush(
                    new Conversation(userId, article.getId(), article.getOriginalLang(), learner.level()));
            try {
                var summary = reader.summary(userId, article.getId());
                TutorAi.Result opening = tutor.opening(new TutorAi.OpeningInput(conversation.memoryId(),
                        conversation.getTargetLang(), learner.explanationLanguage(), conversation.getCefrLevel(),
                        article.getTitle(), summary.summary()));
                messages.saveAndFlush(ConversationMessage.tutor(conversation.getId(), opening.turn().reply(),
                        opening.turn().followUp(), opening.turn().translation(), opening.model()));
            } catch (RuntimeException ex) { // no half-started conversation without its opening question
                conversations.deleteById(conversation.getId());
                throw ex;
            }
        } else {
            String lang = profiles.currentTargetLanguage(userId).orElseThrow(() ->
                    new InvalidRequestException("Add a language to learn before chatting with the tutor"));
            var prefs = profiles.readingPreferences(userId, lang);
            String level = prefs.level() != null ? prefs.level().name() : ReaderService.DEFAULT_LEVEL;
            conversation = conversations.saveAndFlush(new Conversation(userId, null, lang, level, focus));
            if (focus != null) {
                try {
                    TutorAi.Result opening = tutor.focusOpening(new TutorAi.FocusInput(conversation.memoryId(), lang,
                            prefs.explanationLanguage(), level, focus, recentMistakes(userId, lang)));
                    messages.saveAndFlush(ConversationMessage.tutor(conversation.getId(), opening.turn().reply(),
                            opening.turn().followUp(), opening.turn().translation(), opening.model()));
                } catch (RuntimeException ex) {
                    conversations.deleteById(conversation.getId());
                    throw ex;
                }
            }
        }
        return view(conversation, article == null ? null : article.getTitle());
    }

    /** Sends the learner's message, stores it with its corrections, the tutor's answer and the new mistakes. */
    public TurnResult send(UUID userId, long conversationId, String text) {
        Conversation c = owned(userId, conversationId);
        String learnerText = text.strip();
        String explanationLanguage = profiles.readingPreferences(userId, c.getTargetLang()).explanationLanguage();
        List<String> recent = recentMistakes(userId, c.getTargetLang());

        TutorAi.Result result = tutor.reply(new TutorAi.TurnInput(c.memoryId(), c.getTargetLang(),
                explanationLanguage, c.getCefrLevel(), topic(userId, c), c.getFocusCategory(), recent, learnerText));
        TutorTurn turn = result.turn();

        return tx.execute(status -> {
            ConversationMessage learner = messages.save(
                    ConversationMessage.learner(c.getId(), learnerText, turn.corrections(), result.model()));
            ConversationMessage reply = messages.save(
                    ConversationMessage.tutor(c.getId(), turn.reply(), turn.followUp(), turn.translation(),
                            result.model()));
            for (Correction k : turn.corrections()) {
                mistakes.save(new LearnerMistake(userId, c.getTargetLang(), k.category(), k.original(),
                        k.corrected(), k.explanation(), result.model()));
            }
            messages.flush();
            return new TurnResult(view(messages.findById(learner.getId()).orElseThrow()),
                    view(messages.findById(reply.getId()).orElseThrow()));
        });
    }

    /** The conversation's messages, oldest first. 404 for another learner's conversation. */
    public List<MessageView> history(UUID userId, long conversationId) {
        Conversation c = owned(userId, conversationId);
        return messages.findByConversationIdOrderByIdAsc(c.getId()).stream().map(TutorService::view).toList();
    }

    /** A possible answer to the tutor's last message (422 when the tutor has not written yet). */
    public HintView help(UUID userId, long conversationId) {
        Conversation c = owned(userId, conversationId);
        ConversationMessage last = lastTutorMessage(c);
        var hint = tutor.help(assistInput(userId, c, last));
        return new HintView(hint.answer(), hint.translation());
    }

    /** The tutor's last message in easier words (422 when the tutor has not written yet). */
    public SimplerView simpler(UUID userId, long conversationId) {
        Conversation c = owned(userId, conversationId);
        ConversationMessage last = lastTutorMessage(c);
        var simpler = tutor.simpler(assistInput(userId, c, last));
        return new SimplerView(last.getId(), simpler.text(), simpler.translation());
    }

    private ConversationMessage lastTutorMessage(Conversation c) {
        List<ConversationMessage> all = messages.findByConversationIdOrderByIdAsc(c.getId());
        for (int i = all.size() - 1; i >= 0; i--) {
            if (all.get(i).getRole() == ConversationMessage.Role.TUTOR) {
                return all.get(i);
            }
        }
        throw new UnprocessableException("The tutor has not written anything yet");
    }

    private TutorAi.AssistInput assistInput(UUID userId, Conversation c, ConversationMessage tutorMessage) {
        String explanationLanguage = profiles.readingPreferences(userId, c.getTargetLang()).explanationLanguage();
        String text = tutorMessage.getFollowUp() == null || tutorMessage.getFollowUp().isBlank()
                ? tutorMessage.getText() : tutorMessage.getText() + "\n" + tutorMessage.getFollowUp();
        return new TutorAi.AssistInput(c.getTargetLang(), explanationLanguage, c.getCefrLevel(), text);
    }

    /** The 5 most recent mistakes in lang as "original → corrected (CATEGORY)", newest first. */
    private List<String> recentMistakes(UUID userId, String lang) {
        return mistakes.findTop5ByUserIdAndLangOrderByCreatedAtDescIdDesc(userId, lang).stream()
                .map(m -> m.getOriginal() + " → " + m.getCorrected() + " (" + m.getCategory() + ")").toList();
    }

    /** The article's title, else the learner's interests, else "everyday life". */
    private String topic(UUID userId, Conversation c) {
        if (c.getContentItemId() != null) {
            var article = items.findById(c.getContentItemId());
            if (article.isPresent()) {
                return "the news article \"" + article.get().getTitle() + "\"";
            }
        }
        List<String> interests = profiles.interests(userId);
        return interests.isEmpty() ? FREE_TOPIC : String.join(", ", interests);
    }

    private Conversation owned(UUID userId, long id) {
        return conversations.findByIdAndUserId(id, userId)
                .orElseThrow(() -> new ResourceNotFoundException("Conversation " + id + " not found"));
    }

    private ConversationView view(Conversation c, String articleTitle) {
        return new ConversationView(c.getId(), c.getContentItemId(), articleTitle,
                c.getFocusCategory() == null ? null : c.getFocusCategory().name(), c.getTargetLang(), c.getCefrLevel(),
                conversations.findById(c.getId()).map(Conversation::getCreatedAt).orElse(null),
                messages.findByConversationIdOrderByIdAsc(c.getId()).stream().map(TutorService::view).toList());
    }

    static MessageView view(ConversationMessage m) {
        return new MessageView(m.getId(), m.getRole().name(), m.getText(),
                m.getRole() == ConversationMessage.Role.LEARNER
                        ? (m.getCorrections() == null ? List.of() : m.getCorrections()) : null,
                m.getFollowUp(), m.getTranslation(), m.getCreatedAt());
    }
}
