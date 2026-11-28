package com.linguist.ai;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyInt;
import static org.mockito.ArgumentMatchers.anyLong;
import static org.mockito.ArgumentMatchers.anyMap;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.function.Consumer;
import java.util.function.Supplier;

import jakarta.validation.Validation;
import jakarta.validation.Validator;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.mockito.ArgumentCaptor;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.ai.chat.client.ChatClient.CallResponseSpec;
import org.springframework.ai.chat.client.ChatClient.ChatClientRequestSpec;
import org.springframework.ai.chat.client.ChatClient.PromptUserSpec;
import org.springframework.core.io.ClassPathResource;

import com.linguist.ai.ExplainService.ArticleInput;
import com.linguist.ai.ExplainService.Learner;
import com.linguist.ai.ExplainService.SentenceInput;
import com.linguist.ai.ExplainService.WordInput;
import com.linguist.ai.ReaderAiDtos.ArticleSummary;
import com.linguist.ai.ReaderAiDtos.Example;
import com.linguist.ai.ReaderAiDtos.GrammarNote;
import com.linguist.ai.ReaderAiDtos.KeyWord;
import com.linguist.ai.ReaderAiDtos.SentenceExplanation;
import com.linguist.ai.ReaderAiDtos.WordMeaning;

import tools.jackson.databind.json.JsonMapper;

/** ExplainService with a mocked ChatClient, a pass-through cache and the real prompt templates. */
class ExplainServiceTest {

    static final Learner LEARNER = new Learner("en", "A2");
    static final SentenceInput SENTENCE = new SentenceInput(1, "de", 10, "Die Bahn erhöht die Preise.",
            "Fahren wird teurer.", "Kunden sind verärgert.");
    static final SentenceExplanation VALID_EXPLANATION = new SentenceExplanation(
            "The railway is raising prices.", "A simple main clause.",
            List.of(new KeyWord("erhöht", "erhöhen", "raises", "regular verb")),
            new GrammarNote("Present tense", "erhöht is the 3rd person singular.", "Die Bahn erhöht"));
    static final WordMeaning VALID_WORD = new WordMeaning("Preis", "noun", "masculine", "price", List.of("prize"),
            new Example("Der Preis ist hoch.", "The price is high."), "A2",
            List.of(), "The railway is raising prices.", "Preis sounds like price.");

    final ChatClient chatClient = mock(ChatClient.class);
    final ChatClientRequestSpec request = mock(ChatClientRequestSpec.class);
    final CallResponseSpec response = mock(CallResponseSpec.class);
    final LlmCacheService cache = mock(LlmCacheService.class);
    final SearchService search = mock(SearchService.class);
    final Validator validator = Validation.buildDefaultValidatorFactory().getValidator();
    final LlmCacheService realKeys = new LlmCacheService(null, JsonMapper.builder().build(),
            new io.micrometer.core.instrument.simple.SimpleMeterRegistry());
    final List<String> cacheKeys = new ArrayList<>();

    ExplainService service = newService("meta/test-model");

    ExplainService newService(String model) {
        return new ExplainService(chatClient, validator, cache, search, model,
                new ClassPathResource("prompts/explain_sentence.st"),
                new ClassPathResource("prompts/word_meaning.st"),
                new ClassPathResource("prompts/summary.st"));
    }

    @BeforeEach
    @SuppressWarnings("unchecked")
    void setUp() {
        when(chatClient.prompt()).thenReturn(request);
        when(request.user(any(Consumer.class))).thenReturn(request);
        when(request.call()).thenReturn(response);
        when(cache.key(anyString(), anyMap())).thenAnswer(inv -> {
            String key = realKeys.key(inv.getArgument(0), inv.getArgument(1));
            cacheKeys.add(key);
            return key;
        });
        when(cache.getOrCompute(anyString(), anyString(), anyString(), any(), any()))
                .thenAnswer(inv -> ((Supplier<?>) inv.getArgument(4)).get());
        when(search.searchArticleChunks(anyString(), anyLong(), anyInt())).thenReturn(List.of(
                new SearchService.ChunkMatch("c1", "Die Bahn erhöht die Preise. Ab Januar gilt der neue Tarif.",
                        1, "de", "B1", 0, 10, 0.9)));
    }

    /** Runs the prompt().user(...) consumer against a mock spec and returns the template and params it set. */
    @SuppressWarnings("unchecked")
    Map<String, Object> sentParams(int call) {
        ArgumentCaptor<Consumer<PromptUserSpec>> user = ArgumentCaptor.forClass(Consumer.class);
        verify(request, times(call)).user(user.capture());
        PromptUserSpec spec = mock(PromptUserSpec.class);
        when(spec.text(anyString())).thenReturn(spec);
        when(spec.params(anyMap())).thenReturn(spec);
        user.getAllValues().get(call - 1).accept(spec);
        ArgumentCaptor<String> text = ArgumentCaptor.forClass(String.class);
        ArgumentCaptor<Map<String, Object>> params = ArgumentCaptor.forClass(Map.class);
        verify(spec).text(text.capture());
        verify(spec).params(params.capture());
        assertThat(text.getValue()).contains("{level}");
        return params.getValue();
    }

    @Test
    void explainsASentenceWithNeighboursAndRelatedPassages() {
        when(response.entity(SentenceExplanation.class)).thenReturn(VALID_EXPLANATION);

        assertThat(service.explainSentence(SENTENCE, LEARNER)).isEqualTo(VALID_EXPLANATION);

        Map<String, Object> params = sentParams(1);
        assertThat(params).containsEntry("sentence", "Die Bahn erhöht die Preise.")
                .containsEntry("previous_sentence", "Fahren wird teurer.")
                .containsEntry("next_sentence", "Kunden sind verärgert.")
                .containsEntry("target_language", "German")
                .containsEntry("explanation_language", "English")
                .containsEntry("level", "A2");
        assertThat((String) params.get("context")).contains("Ab Januar gilt der neue Tarif.");
        verify(search).searchArticleChunks("Die Bahn erhöht die Preise.", 1, ExplainService.CONTEXT_CHUNKS);
        verify(cache).getOrCompute(anyString(), eq("explain_sentence"), eq("meta/test-model"),
                eq(SentenceExplanation.class), any());
    }

    @Test
    void invalidResultIsRetriedOnce() {
        SentenceExplanation blank = new SentenceExplanation(" ", "x", List.of(), null);
        when(response.entity(SentenceExplanation.class)).thenReturn(blank, VALID_EXPLANATION);

        assertThat(service.explainSentence(SENTENCE, LEARNER)).isEqualTo(VALID_EXPLANATION);
        verify(response, times(2)).entity(SentenceExplanation.class);
    }

    @Test
    void unparsableAnswerIsRetriedOnce() {
        when(response.entity(SentenceExplanation.class))
                .thenThrow(new IllegalStateException("not JSON")).thenReturn(VALID_EXPLANATION);

        assertThat(service.explainSentence(SENTENCE, LEARNER)).isEqualTo(VALID_EXPLANATION);
    }

    @Test
    void twoInvalidResultsFailWithAiResultException() {
        KeyWord noLemma = new KeyWord("erhöht", "", "raises", null);
        when(response.entity(SentenceExplanation.class)).thenReturn(
                new SentenceExplanation("t", "e", List.of(noLemma), null), null);

        assertThatThrownBy(() -> service.explainSentence(SENTENCE, LEARNER))
                .isInstanceOf(AiResultException.class).hasMessageContaining("SentenceExplanation");
        verify(response, times(2)).entity(SentenceExplanation.class);
    }

    @Test
    void explanationStillWorksWhenRelatedPassagesCannotBeFound() {
        when(search.searchArticleChunks(anyString(), anyLong(), anyInt())).thenThrow(new RuntimeException("no key"));
        when(response.entity(SentenceExplanation.class)).thenReturn(VALID_EXPLANATION);

        assertThat(service.explainSentence(SENTENCE, LEARNER)).isEqualTo(VALID_EXPLANATION);
        assertThat(sentParams(1)).containsEntry("context", "");
    }

    @Test
    void wordMeaningIsValidatedIncludingTheCefrLevel() {
        WordMeaning badLevel = new WordMeaning("Preis", "noun", "masculine", "price", List.of(),
                new Example("Der Preis ist hoch.", "The price is high."), "Z9",
                List.of(), "The railway is raising prices.", null);
        when(response.entity(WordMeaning.class)).thenReturn(badLevel, VALID_WORD);

        WordMeaning result = service.wordMeaning(
                new WordInput(1, "de", 10, "Die Bahn erhöht die Preise.", "Preise"), LEARNER);

        assertThat(result).isEqualTo(VALID_WORD);
        assertThat(sentParams(2)).containsEntry("surface_form", "Preise").containsEntry("target_language", "German");
        verify(search, never()).searchArticleChunks(anyString(), anyLong(), anyInt());
    }

    @Test
    void aNewWordMeaningNeedsItsPartsAndSentenceTranslation() {
        WordMeaning withoutTranslation = new WordMeaning("Preis", "noun", "masculine", "price", List.of(),
                new Example("Der Preis ist hoch.", "The price is high."), "A2", null, " ", null);
        when(response.entity(WordMeaning.class)).thenReturn(withoutTranslation, VALID_WORD);

        assertThat(service.wordMeaning(new WordInput(1, "de", 10, "Die Bahn erhöht die Preise.", "Preise"), LEARNER))
                .isEqualTo(VALID_WORD);
        verify(response, times(2)).entity(WordMeaning.class);
    }

    @Test
    void summaryCutsLongArticles() {
        when(response.entity(ArticleSummary.class)).thenReturn(new ArticleSummary("Prices rise.", "Alles wird teurer."));

        service.summarize(new ArticleInput(1, "fr", "Titre", "x".repeat(10_000)), new Learner("te", "B2"));

        Map<String, Object> params = sentParams(1);
        assertThat((String) params.get("article")).hasSize(ExplainService.MAX_ARTICLE_CHARS);
        assertThat(params).containsEntry("explanation_language", "Telugu").containsEntry("target_language", "French");
    }

    @Test
    void cacheKeyChangesWithLevelExplanationLanguageModelAndSentence() {
        when(response.entity(SentenceExplanation.class)).thenReturn(VALID_EXPLANATION);

        service.explainSentence(SENTENCE, LEARNER);
        service.explainSentence(SENTENCE, LEARNER);
        service.explainSentence(SENTENCE, new Learner("en", "B2"));
        service.explainSentence(SENTENCE, new Learner("te", "A2"));
        newService("other/model").explainSentence(SENTENCE, LEARNER);
        service.explainSentence(new SentenceInput(1, "de", 11, "Anderer Satz.", "", ""), LEARNER);

        assertThat(cacheKeys.get(0)).isEqualTo(cacheKeys.get(1)).hasSize(64);
        assertThat(cacheKeys.subList(1, 6)).doesNotHaveDuplicates();
    }
}
