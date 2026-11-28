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

import com.linguist.ai.TutorDtos.AnswerHint;
import com.linguist.ai.TutorDtos.Correction;
import com.linguist.ai.TutorDtos.MistakeCategory;
import com.linguist.ai.TutorDtos.SimplerText;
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
    private final LlmCacheService cache;
    private final String model;
    private final String tutorTemplate;
    private final String openingTemplate;
    private final String focusOpeningTemplate;
    private final String helpTemplate;
    private final String simplerTemplate;

    public TutorAi(@Qualifier("tutorChatClient") ChatClient tutorChatClient, ChatClient chatClient,
                   @Qualifier("tutorChatMemory") ChatMemory memory, Validator validator, LlmCacheService cache,
                   @Value("${spring.ai.openai.chat.options.model}") String model,
                   @Value("classpath:prompts/tutor.st") Resource tutor,
                   @Value("classpath:prompts/tutor_opening.st") Resource opening,
                   @Value("classpath:prompts/tutor_focus_opening.st") Resource focusOpening,
                   @Value("classpath:prompts/tutor_help.st") Resource help,
                   @Value("classpath:prompts/tutor_simpler.st") Resource simpler) {
        this.tutorChatClient = tutorChatClient;
        this.chatClient = chatClient;
        this.memory = memory;
        this.validator = validator;
        this.cache = cache;
        this.model = model;
        this.tutorTemplate = read(tutor);
        this.openingTemplate = read(opening);
        this.focusOpeningTemplate = read(focusOpening);
        this.helpTemplate = read(help);
        this.simplerTemplate = read(simpler);
    }

    /** recentMistakes: "original → corrected (category)" lines, newest first. topic: article title or interests. */
    public record TurnInput(String conversationId, String targetLanguage, String explanationLanguage, String level,
                            String topic, MistakeCategory focus, List<String> recentMistakes, String learnerText) {}

    /** A chat that practises one kind of mistake; recentMistakes as in TurnInput. */
    public record FocusInput(String conversationId, String targetLanguage, String explanationLanguage, String level,
                             MistakeCategory focus, List<String> recentMistakes) {}

    public record OpeningInput(String conversationId, String targetLanguage, String explanationLanguage,
                               String level, String title, String summary) {}

    /** The tutor's message the learner wants help with (reply and follow-up as one text). */
    public record AssistInput(String targetLanguage, String explanationLanguage, String level, String tutorMessage) {}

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
        params.put("focus", in.focus() == null ? "none (free conversation)" : focusText(in.focus()));
        params.put("recent_mistakes", mistakeLines(in.recentMistakes()));
        String system = fill(tutorTemplate, params);

        cache.recordUncacheable("tutor_reply"); // depends on the whole conversation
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
                if (AiFailures.isProviderFailure(ex) || ex instanceof AiBudgetExceededException) {
                    // the client already retried / no budget left: don't keep the learner's message
                    restore(in.conversationId(), before);
                    AiFailures.rethrowIfProviderFailure(ex, "Tutor reply");
                }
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
        // Same article, level and languages give the same opening: shared through llm_cache.
        Map<String, Object> key = new HashMap<>(params);
        key.put("model", model);
        key.put("template", LlmCacheService.sha256(openingTemplate));
        TutorTurn opening = cache.getOrCompute(cache.key("tutor_opening", key), "tutor_opening", model,
                TutorTurn.class, () -> generateFirstTurn(system));
        memory.add(in.conversationId(), new AssistantMessage(asText(opening)));
        return new Result(opening, model);
    }

    /** The tutor's first message in a focus chat: a short practice question on that kind of mistake. */
    public Result focusOpening(FocusInput in) {
        Map<String, Object> params = params(in.targetLanguage(), in.explanationLanguage(), in.level());
        params.put("focus", focusText(in.focus()));
        params.put("recent_mistakes", mistakeLines(in.recentMistakes()));
        cache.recordUncacheable("tutor_focus_opening"); // uses the learner's own mistakes
        TutorTurn opening = generateFirstTurn(fill(focusOpeningTemplate, params));
        memory.add(in.conversationId(), new AssistantMessage(asText(opening)));
        return new Result(opening, model);
    }

    /** "Help me answer": a possible answer to the tutor's message. Cached in llm_cache; not added to memory. */
    public AnswerHint help(AssistInput in) {
        return assist("tutor_help", helpTemplate, in, AnswerHint.class);
    }

    /** "Say it simpler": the tutor's message in easier words. Cached in llm_cache; not added to memory. */
    public SimplerText simpler(AssistInput in) {
        return assist("tutor_simpler", simplerTemplate, in, SimplerText.class);
    }

    private <T> T assist(String operation, String template, AssistInput in, Class<T> type) {
        Map<String, Object> params = params(in.targetLanguage(), in.explanationLanguage(), in.level());
        params.put("tutor_message", in.tutorMessage());
        Map<String, Object> key = new HashMap<>(params);
        key.put("model", model);
        key.put("template", LlmCacheService.sha256(template));
        String prompt = fill(template, params);
        return cache.getOrCompute(cache.key(operation, key), operation, model, type, () -> {
            String problem = null;
            for (int attempt = 1; attempt <= 2; attempt++) {
                try {
                    T result = chatClient.prompt().user(prompt).call().entity(type);
                    if (result == null) {
                        problem = "empty result";
                    } else {
                        var violations = validator.validate(result);
                        if (violations.isEmpty()) {
                            return result;
                        }
                        problem = violations.stream().map(v -> v.getPropertyPath() + " " + v.getMessage()).sorted()
                                .collect(Collectors.joining(", "));
                    }
                } catch (RuntimeException ex) {
                    AiFailures.rethrowIfProviderFailure(ex, type.getSimpleName());
                    problem = ex.getClass().getSimpleName() + ": " + ex.getMessage();
                }
                log.warn("Invalid {} (attempt {}): {}", type.getSimpleName(), attempt, problem);
            }
            throw new AiResultException(type.getSimpleName() + " was invalid twice: " + problem);
        });
    }

    /** Generates the tutor's first turn without memory (validated, asked again once). */
    private TutorTurn generateFirstTurn(String system) {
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
                    return new TutorTurn(turn.reply(), List.of(), turn.followUp(), turn.translation());
                }
            } catch (RuntimeException ex) {
                AiFailures.rethrowIfProviderFailure(ex, "Tutor opening");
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
        return new TutorTurn(turn.reply(), List.copyOf(kept), turn.followUp(), turn.translation());
    }

    /** "CONJUGATION" → "conjugation (CONJUGATION)", readable in the prompt. */
    static String focusText(MistakeCategory focus) {
        return focus.name().toLowerCase(java.util.Locale.ROOT).replace('_', ' ') + " (" + focus.name() + ")";
    }

    private static String mistakeLines(List<String> mistakes) {
        return mistakes.isEmpty() ? "(none yet)"
                : mistakes.stream().map(m -> "- " + m).collect(Collectors.joining("\n"));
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
