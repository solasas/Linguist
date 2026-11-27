package com.linguist.ai;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import jakarta.validation.Validator;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.io.Resource;
import org.springframework.stereotype.Service;

import com.linguist.ai.LessonDtos.Lesson;

/**
 * Generates a lesson from an article with lesson.st. A result must pass Bean Validation and the article checks
 * in LessonValidator; otherwise it is generated once more, and if that also fails the bad items are dropped.
 */
@Service
public class LessonGenerator {

    private static final Logger log = LoggerFactory.getLogger(LessonGenerator.class);
    static final int MAX_ARTICLE_CHARS = 6000;
    private static final Map<String, String> LANGUAGE_NAMES =
            Map.of("de", "German", "fr", "French", "en", "English", "te", "Telugu");

    private final ChatClient chatClient;
    private final Validator validator;
    private final String model;
    private final String template;

    public LessonGenerator(ChatClient chatClient, Validator validator,
                           @Value("${spring.ai.openai.chat.options.model}") String model,
                           @Value("classpath:prompts/lesson.st") Resource template) {
        this.chatClient = chatClient;
        this.validator = validator;
        this.model = model;
        try {
            this.template = template.getContentAsString(StandardCharsets.UTF_8);
        } catch (IOException ex) {
            throw new UncheckedIOException("Cannot read prompt template " + template, ex);
        }
    }

    /** A word the lesson may teach, as found in the article. */
    public record CandidateWord(String lemma, String partOfSpeech, String surfaceForm) {}

    public record LessonInput(String targetLanguage, String explanationLanguage, String level, String title,
                              String articleText, List<CandidateWord> candidates) {}

    /** cleaned: bad items were dropped, so the lesson may have fewer items than requested. */
    public record GeneratedLesson(Lesson lesson, String model, boolean cleaned) {}

    public GeneratedLesson generate(LessonInput in) {
        Map<String, Object> params = params(in);
        Lesson last = null;
        for (int attempt = 1; attempt <= 2; attempt++) {
            Lesson result = callOnce(params, attempt);
            if (result == null) {
                continue;
            }
            last = result;
            List<String> problems = problems(result, in.articleText());
            if (problems.isEmpty()) {
                return new GeneratedLesson(result, model, false);
            }
            log.warn("Invalid lesson from the model (attempt {}): {}", attempt, problems);
        }
        if (last == null) {
            throw new AiResultException("Lesson could not be generated: the model gave no readable answer twice");
        }
        Lesson cleaned = LessonValidator.dropBadItems(last, in.articleText());
        if (!LessonValidator.isUsable(cleaned)) {
            throw new AiResultException("Lesson was invalid twice and too little was left after removing bad items");
        }
        return new GeneratedLesson(cleaned, model, true);
    }

    List<String> problems(Lesson lesson, String articleText) {
        List<String> problems = validator.validate(lesson).stream()
                .map(v -> v.getPropertyPath() + " " + v.getMessage()).sorted().collect(Collectors.toList());
        problems.addAll(LessonValidator.problems(lesson, articleText));
        return problems;
    }

    private Lesson callOnce(Map<String, Object> params, int attempt) {
        try {
            return chatClient.prompt().user(u -> u.text(template).params(params)).call().entity(Lesson.class);
        } catch (RuntimeException ex) { // e.g. the answer was not valid JSON for the record
            log.warn("Unreadable lesson from the model (attempt {}): {}", attempt, ex.getMessage());
            return null;
        }
    }

    private static Map<String, Object> params(LessonInput in) {
        String article = in.articleText().length() > MAX_ARTICLE_CHARS
                ? in.articleText().substring(0, MAX_ARTICLE_CHARS) : in.articleText();
        Map<String, Object> params = new HashMap<>();
        params.put("target_language", LANGUAGE_NAMES.getOrDefault(in.targetLanguage(), in.targetLanguage()));
        params.put("explanation_language", LANGUAGE_NAMES.getOrDefault(in.explanationLanguage(), in.explanationLanguage()));
        params.put("level", in.level());
        params.put("title", in.title());
        params.put("article", article);
        params.put("candidate_words", in.candidates().stream()
                .map(c -> "- " + c.lemma() + " (" + c.partOfSpeech() + ", \"" + c.surfaceForm() + "\")")
                .collect(Collectors.joining("\n")));
        return params;
    }
}
