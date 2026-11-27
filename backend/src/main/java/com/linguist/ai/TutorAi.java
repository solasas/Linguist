package com.linguist.ai;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.stream.Collectors;

import jakarta.validation.ConstraintViolation;
import jakarta.validation.Validator;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.ai.chat.memory.ChatMemory;
import org.springframework.ai.chat.messages.AssistantMessage;
import org.springframework.ai.chat.messages.Message;
import org.springframework.ai.chat.prompt.PromptTemplate;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.io.Resource;
import org.springframework.stereotype.Service;

import com.linguist.ai.TutorDtos.Correction;
import com.linguist.ai.TutorDtos.TutorTurn;

/**
 * The tutor's model calls. Each conversation's context lives in the tutor ChatMemory (last 20 messages),
 * keyed by the conversation id that is always passed explicitly as ChatMemory.CONVERSATION_ID.
 * The filled tutor.st goes in the system prompt, so memory only holds the learner's words and the tutor's turns.
 */
@Service
public class TutorAi {

    private static final Logger log = LoggerFactory.getLogger(TutorAi.class);

    private final ChatClient tutorChatClient;
    private final ChatClient chatClient; // stateless, for the opening
    private final ChatMemory memory;
    private final Validator validator;
    private final String model;
    private final String tutorTemplate;
    private final String openingTemplate;

    public TutorAi(@Qualifier("tutorChatClient") ChatClient tutorChatClient, ChatClient chatClient,
                   @Qualifier("tutorChatMemory") ChatMemory memory, Validator validator,
                   @Value("${spring.ai.openai.chat.options.model}") String model,
                   @Value("classpath:prompts/tutor.st") Resource tutor,
                   @Value("classpath:prompts/tutor_opening.st") Resource opening) {
        this.tutorChatClient = tutorChatClient;
        this.chatClient = chatClient;
        this.memory = memory;
        this.validator = validator;
        this.model = model;
        this.tutorTemplate = read(tutor);
        this.openingTemplate = read(opening);
    }

    /** recentMistakes: "original → corrected (category)" lines, newest first. topic: article title or interests. */
    public record TurnInput(String conversationId, String targetLanguage, String explanationLanguage, String level,
                            String topic, List<String> recentMistakes, String learnerText) {}

    public record OpeningInput(String conversationId, String targetLanguage, String explanationLanguage,
                               String level, String title, String summary) {}

    /** A validated turn and the model that produced it. */
    public record Result(TutorTurn turn, String model) {}

    public String model() {
        return model;
    }

    /**
     * Answers the learner. The learner's text and the tutor's answer are added to the conversation's memory by
     * MessageChatMemoryAdvisor. An invalid answer is asked for once more (memory is restored first, so the
     * learner's message is not stored twice); corrections whose original text is not in the learner's message
     * are dropped (plain code).
     */
    public Result reply(TurnInput in) {
        Map<String, Object> params = params(in.targetLanguage(), in.explanationLanguage(), in.level());
        params.put("topic", in.topic());
        params.put("recent_mistakes", in.recentMistakes().isEmpty() ? "(none yet)"
                : in.recentMistakes().stream().map(m -> "- " + m).collect(Collectors.joining("\n")));
        String system = fill(tutorTemplate, params);

        List<Message> before = memory.get(in.conversationId());
        String problem = null;
        for (int attempt = 1; attempt <= 2; attempt++) {
            if (attempt == 2) {
                restore(in.conversationId(), before);
            }
            try {
                TutorTurn turn = tutorChatClient.prompt()
                        .system(system)
                        .user(in.learnerText())
                        .advisors(a -> a.param(ChatMemory.CONVERSATION_ID, in.conversationId()))
                        .call()
                        .entity(TutorTurn.class);
                problem = problems(turn);
                if (problem == null) {
                    return new Result(keepRealCorrections(turn, in.learnerText()), model);
                }
            } catch (RuntimeException ex) { // e.g. the answer was not valid JSON for TutorTurn
                problem = ex.getClass().getSimpleName() + ": " + ex.getMessage();
            }
            log.warn("Invalid TutorTurn (attempt {}): {}", attempt, problem);
        }
        restore(in.conversationId(), before);
        throw new AiResultException("TutorTurn was invalid twice: " + problem);
    }

    /**
     * The tutor's first message about an article. Generated with the stateless ChatClient (there is no learner
     * message yet), then added to the conversation's memory as the tutor's turn so later replies follow on.
     */
    public Result opening(OpeningInput in) {
        Map<String, Object> params = params(in.targetLanguage(), in.explanationLanguage(), in.level());
        params.put("title", in.title());
        params.put("summary", in.summary());
        String system = fill(openingTemplate, params);
        String problem = null;
        for (int attempt = 1; attempt <= 2; attempt++) {
            try {
                TutorTurn turn = chatClient.prompt()
                        .system(system)
                        .user("Start the conversation.")
                        .call()
                        .entity(TutorTurn.class);
                problem = problems(turn);
                if (problem == null) {
                    TutorTurn opening = new TutorTurn(turn.reply(), List.of(), turn.followUp());
                    memory.add(in.conversationId(), new AssistantMessage(asText(opening)));
                    return new Result(opening, model);
                }
            } catch (RuntimeException ex) {
                problem = ex.getClass().getSimpleName() + ": " + ex.getMessage();
            }
            log.warn("Invalid opening TutorTurn (attempt {}): {}", attempt, problem);
        }
        throw new AiResultException("Opening TutorTurn was invalid twice: " + problem);
    }

    /** Null when valid, else what is wrong. */
    String problems(TutorTurn turn) {
        if (turn == null) {
            return "empty result";
        }
        Set<ConstraintViolation<TutorTurn>> violations = validator.validate(turn);
        if (violations.isEmpty()) {
            return null;
        }
        return violations.stream().map(v -> v.getPropertyPath() + " " + v.getMessage()).sorted()
                .collect(Collectors.joining(", "));
    }

    /** Drops corrections that do not quote the learner, or that change nothing. */
    static TutorTurn keepRealCorrections(TutorTurn turn, String learnerText) {
        String text = learnerText.toLowerCase(Locale.ROOT);
        List<Correction> kept = new ArrayList<>();
        for (Correction c : turn.corrections()) {
            boolean quotes = text.contains(c.original().strip().toLowerCase(Locale.ROOT));
            boolean changes = !c.original().strip().equals(c.corrected().strip());
            if (quotes && changes) {
                kept.add(c);
            }
        }
        return new TutorTurn(turn.reply(), List.copyOf(kept), turn.followUp());
    }

    static String asText(TutorTurn turn) {
        return turn.followUp() == null || turn.followUp().isBlank() ? turn.reply()
                : turn.reply() + "\n" + turn.followUp();
    }

    private void restore(String conversationId, List<Message> messages) {
        memory.clear(conversationId);
        if (!messages.isEmpty()) {
            memory.add(conversationId, messages);
        }
    }

    private static Map<String, Object> params(String targetLanguage, String explanationLanguage, String level) {
        Map<String, Object> params = new HashMap<>();
        params.put("target_language", ExplainService.LANGUAGE_NAMES.getOrDefault(targetLanguage, targetLanguage));
        params.put("explanation_language",
                ExplainService.LANGUAGE_NAMES.getOrDefault(explanationLanguage, explanationLanguage));
        params.put("level", level);
        return params;
    }

    private static String fill(String template, Map<String, Object> params) {
        return new PromptTemplate(template).render(params);
    }

    private static String read(Resource resource) {
        try {
            return resource.getContentAsString(StandardCharsets.UTF_8);
        } catch (IOException ex) {
            throw new UncheckedIOException(ex);
        }
    }
}
