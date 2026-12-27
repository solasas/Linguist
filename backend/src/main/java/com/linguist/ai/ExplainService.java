package com.linguist.ai;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.stream.Collectors;

import jakarta.validation.ConstraintViolation;
import jakarta.validation.Validator;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.io.Resource;
import org.springframework.stereotype.Service;

import com.linguist.ai.ReaderAiDtos.ArticleSummary;
import com.linguist.ai.ReaderAiDtos.SentenceExplanation;
import com.linguist.ai.ReaderAiDtos.WordMeaning;

/**
 * Reader explanations: sentence explanations, word meanings and article summaries.
 * Each answer is validated (retried once if invalid) and cached in llm_cache with the model name.
 */
@Service
public class ExplainService {

    private static final Logger log = LoggerFactory.getLogger(ExplainService.class);

    static final int CONTEXT_CHUNKS = 3;
    static final int MAX_ARTICLE_CHARS = 6000;
    /** Only for the prompt text; data always uses BCP 47 tags. */
    static final Map<String, String> LANGUAGE_NAMES =
            Map.of("de", "German", "fr", "French", "en", "English", "te", "Telugu", "hi", "Hindi");

    private final ChatClient chatClient;
    private final Validator validator;
    private final LlmCacheService cache;
    private final SearchService search;
    private final String model;
    private final String explainSentenceTemplate;
    private final String wordMeaningTemplate;
    private final String summaryTemplate;

    public ExplainService(ChatClient chatClient, Validator validator, LlmCacheService cache, SearchService search,
                          @Value("${spring.ai.openai.chat.options.model}") String model,
                          @Value("classpath:prompts/explain_sentence.st") Resource explainSentence,
                          @Value("classpath:prompts/word_meaning.st") Resource wordMeaning,
                          @Value("classpath:prompts/summary.st") Resource summary) {
        this.chatClient = chatClient;
        this.validator = validator;
        this.cache = cache;
        this.search = search;
        this.model = model;
        this.explainSentenceTemplate = read(explainSentence);
        this.wordMeaningTemplate = read(wordMeaning);
        this.summaryTemplate = read(summary);
    }

    // ------------------------------------------------------------------ inputs (plain data, no entities)

    /** Who is reading: explanations are written in explanationLanguage, pitched at level. */
    public record Learner(String explanationLanguage, String level) {}

    /** previous/next may be empty for the first or last sentence. */
    public record SentenceInput(long articleId, String targetLanguage, long sentenceId, String sentence,
                                String previous, String next) {}

    public record WordInput(long articleId, String targetLanguage, long sentenceId, String sentence,
                            String surfaceForm) {}

    public record ArticleInput(long articleId, String targetLanguage, String title, String text) {}

    // ------------------------------------------------------------------ operations

    public SentenceExplanation explainSentence(SentenceInput in, Learner learner) {
        Map<String, Object> keyInputs = keyInputs(learner, explainSentenceTemplate);
        keyInputs.putAll(Map.of("sentenceId", in.sentenceId(), "sentence", in.sentence(),
                "previous", in.previous(), "next", in.next(), "targetLanguage", in.targetLanguage()));
        return cached("explain_sentence", keyInputs, SentenceExplanation.class, () -> {
            Map<String, Object> params = params(in.targetLanguage(), learner);
            params.put("sentence", in.sentence());
            params.put("previous_sentence", in.previous());
            params.put("next_sentence", in.next());
            params.put("context", relatedPassages(in.sentence(), in.articleId(), in.sentence()));
            return call(explainSentenceTemplate, params, SentenceExplanation.class);
        });
    }

    public WordMeaning wordMeaning(WordInput in, Learner learner) {
        return cache.getOrCompute(wordMeaningKey(in, learner), "word_meaning", model, WordMeaning.class, () -> {
            Map<String, Object> params = params(in.targetLanguage(), learner);
            params.put("sentence", in.sentence());
            params.put("surface_form", in.surfaceForm());
            return call(wordMeaningTemplate, params, WordMeaning.class);
        });
    }

    /** The llm_cache key under which wordMeaning stores its answer for these inputs. */
    public String wordMeaningKey(WordInput in, Learner learner) {
        Map<String, Object> keyInputs = keyInputs(learner, wordMeaningTemplate);
        keyInputs.putAll(Map.of("sentenceId", in.sentenceId(), "sentence", in.sentence(),
                "surfaceForm", in.surfaceForm(), "targetLanguage", in.targetLanguage()));
        return cache.key("word_meaning", keyInputs);
    }

    /** Word meanings already in llm_cache, by key. Never calls the model. */
    public Map<String, WordMeaning> cachedWordMeanings(java.util.Collection<String> keys) {
        return cache.findAll(keys, WordMeaning.class);
    }

    public ArticleSummary summarize(ArticleInput in, Learner learner) {
        String article = in.text().length() > MAX_ARTICLE_CHARS ? in.text().substring(0, MAX_ARTICLE_CHARS) : in.text();
        Map<String, Object> keyInputs = keyInputs(learner, summaryTemplate);
        keyInputs.putAll(Map.of("articleId", in.articleId(), "title", in.title(),
                "textHash", LlmCacheService.sha256(article), "targetLanguage", in.targetLanguage()));
        return cached("summary", keyInputs, ArticleSummary.class, () -> {
            Map<String, Object> params = params(in.targetLanguage(), learner);
            params.put("title", in.title());
            params.put("article", article);
            return call(summaryTemplate, params, ArticleSummary.class);
        });
    }

    // ------------------------------------------------------------------ helpers

    /** Calls the model and validates the result; one retry on an invalid or unparsable answer. */
    <T> T call(String template, Map<String, Object> params, Class<T> type) {
        String problem = null;
        for (int attempt = 1; attempt <= 2; attempt++) {
            try {
                T result = chatClient.prompt().user(u -> u.text(template).params(params)).call().entity(type);
                if (result == null) {
                    problem = "empty result";
                } else {
                    Set<ConstraintViolation<T>> violations = validator.validate(result);
                    if (violations.isEmpty()) {
                        return result;
                    }
                    problem = violations.stream().map(v -> v.getPropertyPath() + " " + v.getMessage())
                            .sorted().collect(Collectors.joining(", "));
                }
            } catch (RuntimeException ex) { // e.g. the answer was not valid JSON for the record
                AiFailures.rethrowIfProviderFailure(ex, type.getSimpleName()); // the client already retried those
                problem = ex.getClass().getSimpleName() + ": " + ex.getMessage();
            }
            log.warn("Invalid {} from the model (attempt {}): {}", type.getSimpleName(), attempt, problem);
        }
        throw new AiResultException(type.getSimpleName() + " was invalid twice: " + problem);
    }

    private <T> T cached(String operation, Map<String, Object> keyInputs, Class<T> type, java.util.function.Supplier<T> compute) {
        return cache.getOrCompute(cache.key(operation, keyInputs), operation, model, type, compute);
    }

    private Map<String, Object> keyInputs(Learner learner, String template) {
        Map<String, Object> inputs = new HashMap<>();
        inputs.put("explanationLanguage", learner.explanationLanguage());
        inputs.put("level", learner.level());
        inputs.put("model", model);
        inputs.put("template", LlmCacheService.sha256(template));
        return inputs;
    }

    private static Map<String, Object> params(String targetLanguage, Learner learner) {
        Map<String, Object> params = new HashMap<>();
        params.put("target_language", name(targetLanguage));
        params.put("explanation_language", name(learner.explanationLanguage()));
        params.put("level", learner.level());
        return params;
    }

    /** Top chunks of the same article for the sentence; empty if the article is not embedded or search fails. */
    private String relatedPassages(String query, long articleId, String exclude) {
        try {
            List<SearchService.ChunkMatch> chunks = search.searchArticleChunks(query, articleId, CONTEXT_CHUNKS);
            return chunks.stream().map(SearchService.ChunkMatch::content)
                    .filter(c -> !c.equals(exclude)).collect(Collectors.joining("\n---\n"));
        } catch (RuntimeException ex) {
            log.warn("No related passages for article {}: {}", articleId, ex.getMessage());
            return "";
        }
    }

    private static String name(String tag) {
        return LANGUAGE_NAMES.getOrDefault(tag, tag);
    }

    private static String read(Resource resource) {
        try {
            return resource.getContentAsString(StandardCharsets.UTF_8);
        } catch (IOException ex) {
            throw new UncheckedIOException("Cannot read prompt template " + resource, ex);
        }
    }
}
