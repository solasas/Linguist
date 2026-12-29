package com.linguist.vocab;

import static org.assertj.core.api.Assertions.assertThat;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.jwt;
import static org.springframework.security.test.web.servlet.setup.SecurityMockMvcConfigurers.springSecurity;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.header;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import java.util.List;
import java.util.UUID;
import java.util.function.Consumer;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.mockito.Answers;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.ai.embedding.EmbeddingModel;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.context.annotation.Import;
import org.springframework.http.MediaType;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;
import org.springframework.test.web.servlet.request.MockHttpServletRequestBuilder;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.web.context.WebApplicationContext;

import com.jayway.jsonpath.JsonPath;
import com.linguist.TestData;
import com.linguist.ai.ReaderAiDtos.Example;
import com.linguist.ai.ReaderAiDtos.WordMeaning;
import com.linguist.TestcontainersConfiguration;

/** /api/vocabulary (save, list, review) against the real database; the model is mocked. */
@SpringBootTest
@ActiveProfiles("test")
@Import(TestcontainersConfiguration.class)
class VocabularyApiTest {

    @Autowired WebApplicationContext context;
    @Autowired JdbcTemplate jdbc;
    @MockitoBean(answers = Answers.RETURNS_DEEP_STUBS) ChatClient chatClient;
    @MockitoBean EmbeddingModel embeddingModel;

    static final WordMeaning MEANING = new WordMeaning("Preis", "noun", "masculine", "price", List.of("prize"),
            new Example("Der Preis ist hoch.", "The price is high."), "A2",
            List.of(), "The railway is raising prices.", "Preis sounds like price.");

    MockMvc mvc;
    UUID userId = UUID.randomUUID();
    long article, otherArticle, first, second, preis;

    @BeforeEach
    @SuppressWarnings("unchecked")
    void setUp() {
        mvc = MockMvcBuilders.webAppContextSetup(context).apply(springSecurity()).build();
        when(embeddingModel.embed(anyString())).thenReturn(TestData.filled(0.01f));
        jdbc.execute("TRUNCATE users, content_items, vocabulary_items, llm_cache RESTART IDENTITY CASCADE");
        jdbc.update("DELETE FROM sources WHERE name = 'Test'");
        long source = TestData.source(jdbc, "de");
        article = TestData.article(jdbc, source, "de", "Bahn", "B1", "READY", "1 hour",
                "Die Bahn erhöht die Preise. Die Preise steigen weiter. Das ist so.");
        otherArticle = TestData.article(jdbc, source, "de", "Andere", "B1", "READY", "1 hour", "Ganz anders.");
        List<Long> ids = jdbc.queryForList("SELECT id FROM content_sentences WHERE content_item_id = ? ORDER BY position",
                Long.class, article);
        first = ids.get(0);
        second = ids.get(1);
        // The pipeline links "Preise" once per article, to its first sentence.
        preis = jdbc.queryForObject("INSERT INTO vocabulary_items (lang, lemma, pos, frequency_rank) "
                + "VALUES ('de', 'preis', 'NOUN', 900) RETURNING id", Long.class);
        jdbc.update("INSERT INTO content_vocabulary (content_item_id, vocabulary_item_id, sentence_id, surface_form, "
                + "char_start, char_end) VALUES (?, ?, ?, 'Preise', 19, 25)", article, preis, first);
        jdbc.update("INSERT INTO vocabulary_items (lang, lemma, pos, frequency_rank) VALUES "
                + "('de', 'steigen', 'VERB', 1500), ('de', 'steigen', 'NOUN', NULL), ('fr', 'steigen', 'VERB', 1)");
    }

    ResultActions save(UUID user, String json) throws Exception {
        return mvc.perform(as(user, post("/api/vocabulary")).contentType(MediaType.APPLICATION_JSON).content(json));
    }

    String body(long articleId, long sentenceId, String surfaceForm, String lemma) {
        return "{\"sourceContentItemId\":%d,\"sentenceId\":%d,\"surfaceForm\":\"%s\"%s}".formatted(articleId,
                sentenceId, surfaceForm, lemma == null ? "" : ",\"lemma\":\"" + lemma + "\"");
    }

    MockHttpServletRequestBuilder as(UUID user, MockHttpServletRequestBuilder request) {
        return request.with(jwt().jwt(j -> j.subject(user.toString())
                .claim("email", user + "@example.com").audience(List.of("authenticated"))));
    }

    ResultActions list(String status) throws Exception {
        return mvc.perform(as(userId, get("/api/vocabulary" + (status == null ? "" : "?status=" + status))));
    }

    ResultActions review(UUID user, long id, String json) throws Exception {
        return mvc.perform(as(user, post("/api/vocabulary/" + id + "/review"))
                .contentType(MediaType.APPLICATION_JSON).content(json));
    }

    long saveId(String json) throws Exception {
        String response = save(userId, json).andExpect(status().isCreated()).andReturn().getResponse().getContentAsString();
        return ((Number) JsonPath.read(response, "$.id")).longValue();
    }

    static void isProblem(ResultActions result, int status) throws Exception {
        result.andExpect(status().is(status))
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_PROBLEM_JSON));
    }

    @Test
    void savesTheWordThePipelineLinkedInTheArticleDueNow() throws Exception {
        // Second sentence: the link points at the first one, but the same word form maps to the same item.
        save(userId, body(article, second, "Preise", null))
                .andExpect(status().isCreated())
                .andExpect(header().exists("Location"))
                .andExpect(jsonPath("$.vocabularyItemId").value(preis))
                .andExpect(jsonPath("$.lemma").value("preis"))
                .andExpect(jsonPath("$.partOfSpeech").value("NOUN"))
                .andExpect(jsonPath("$.language").value("de"))
                .andExpect(jsonPath("$.surfaceForm").value("Preise"))
                .andExpect(jsonPath("$.sourceContentItemId").value(article))
                .andExpect(jsonPath("$.sentenceId").value(second))
                .andExpect(jsonPath("$.sentence").value("Die Preise steigen weiter."))
                .andExpect(jsonPath("$.sourceTitle").value("Bahn"))
                .andExpect(jsonPath("$.due").value(true))
                .andExpect(jsonPath("$.dueAt").isNotEmpty())
                .andExpect(jsonPath("$.savedAt").isNotEmpty())
                .andExpect(jsonPath("$.nextReview.againDays").value(1))
                .andExpect(jsonPath("$.nextReview.goodDays").value(1));
        // due_at comes from the app's clock; compare with it (the database clock may drift a little)
        assertThat(jdbc.queryForObject("SELECT count(*) FROM vocabulary_progress WHERE user_id = ? "
                + "AND due_at <= ? AND repetitions = 0", Integer.class, userId,
                java.sql.Timestamp.from(java.time.Instant.now()))).isEqualTo(1);
    }

    @Test
    void fallsBackToTheLemmaInTheArticlesLanguage() throws Exception {
        save(userId, body(article, second, "steigen", "Steigen"))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.lemma").value("steigen"))
                .andExpect(jsonPath("$.partOfSpeech").value("VERB"))   // most frequent entry, German one
                .andExpect(jsonPath("$.language").value("de"));
    }

    @Test
    void savingTwiceIsAConflictPerLearner() throws Exception {
        save(userId, body(article, first, "Preise", null)).andExpect(status().isCreated());
        isProblem(save(userId, body(article, first, "preise", null)), 409);
        save(UUID.randomUUID(), body(article, first, "Preise", null)).andExpect(status().isCreated());
    }

    @Test
    void anExplicitVocabularyItemIdIsUsedWhenGiven() throws Exception {
        long steigen = jdbc.queryForObject("SELECT id FROM vocabulary_items WHERE lang = 'de' AND pos = 'NOUN' "
                + "AND lemma = 'steigen'", Long.class);
        long french = jdbc.queryForObject("SELECT id FROM vocabulary_items WHERE lang = 'fr'", Long.class);
        String withItem = "{\"sourceContentItemId\":%d,\"sentenceId\":%d,\"surfaceForm\":\"steigen\","
                + "\"vocabularyItemId\":%d}";
        save(userId, withItem.formatted(article, second, steigen))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.partOfSpeech").value("NOUN"));
        isProblem(save(userId, withItem.formatted(article, second, french)), 400); // other language
        isProblem(save(userId, withItem.formatted(article, second, 999999)), 404);
    }

    @Test
    void listsWordsWithTheMeaningTheReaderShowedAndTheSourceSentence() throws Exception {
        when(chatClient.prompt().user(any(Consumer.class)).call().entity(WordMeaning.class)).thenReturn(MEANING);
        mvc.perform(as(userId, post("/api/articles/" + article + "/word")).contentType(MediaType.APPLICATION_JSON)
                .content("{\"surfaceForm\":\"Preise\",\"sentenceId\":" + first + "}")).andExpect(status().isOk());

        long preise = saveId(body(article, first, "Preise", null));
        long steigen = saveId(body(article, second, "steigen", "steigen")); // never looked up: no meaning
        jdbc.update("UPDATE vocabulary_progress SET due_at = now() + interval '3 days' WHERE id = ?", steigen);

        list(null).andExpect(status().isOk())
                .andExpect(jsonPath("$.dueCount").value(1))
                .andExpect(jsonPath("$.words.length()").value(2))
                .andExpect(jsonPath("$.words[0].id").value(steigen)) // newest first
                .andExpect(jsonPath("$.words[0].meaning").doesNotExist())
                .andExpect(jsonPath("$.words[0].due").value(false))
                .andExpect(jsonPath("$.words[1].meaning.meaningInContext").value("price"))
                .andExpect(jsonPath("$.words[1].meaning.example.sentence").value("Der Preis ist hoch."))
                .andExpect(jsonPath("$.words[1].sentence").value("Die Bahn erhöht die Preise."))
                .andExpect(jsonPath("$.words[1].sourceTitle").value("Bahn"));
        list("DUE").andExpect(jsonPath("$.words[*].id").value(org.hamcrest.Matchers.contains((int) preise)));
        isProblem(list("SOON"), 400);

        // Re-enriching the article replaces its sentences: the word stays, without its sentence.
        jdbc.update("DELETE FROM content_sentences WHERE content_item_id = ?", article);
        list(null).andExpect(jsonPath("$.words[1].sentence").doesNotExist())
                .andExpect(jsonPath("$.words[1].lemma").value("preis"));
    }

    @Test
    void savedWordsShowThePipelinesGenderAndNeverTheModels() throws Exception {
        when(chatClient.prompt().user(any(Consumer.class)).call().entity(WordMeaning.class))
                .thenReturn(MEANING.withLemmaAndGender("der Preis", "feminine"));
        mvc.perform(as(userId, post("/api/articles/" + article + "/word")).contentType(MediaType.APPLICATION_JSON)
                .content("{\"surfaceForm\":\"Preise\",\"sentenceId\":" + first + "}"))
                .andExpect(jsonPath("$.lemma").value("Preis"))
                .andExpect(jsonPath("$.gender").doesNotExist()); // the pipeline is not sure: no gender

        // The pipeline decides later: the meaning in the cache is corrected without a new model call.
        jdbc.update("UPDATE vocabulary_items SET gender = 'masculine' WHERE id = ?", preis);
        save(userId, body(article, first, "Preise", null)).andExpect(status().isCreated())
                .andExpect(jsonPath("$.meaning.gender").value("masculine"));
        list(null).andExpect(jsonPath("$.words[0].meaning.gender").value("masculine"))
                .andExpect(jsonPath("$.words[0].meaning.lemma").value("Preis"));
    }

    @Test
    void theListAndDueCountCanBeLimitedToOneLanguage() throws Exception {
        saveId(body(article, first, "Preise", null)); // German
        for (String lang : List.of("de", "fr")) {
            int expected = lang.equals("de") ? 1 : 0;
            for (String status : List.of("ALL", "DUE")) {
                mvc.perform(as(userId, get("/api/vocabulary?status=" + status + "&lang=" + lang)))
                        .andExpect(status().isOk())
                        .andExpect(jsonPath("$.words.length()").value(expected))
                        .andExpect(jsonPath("$.dueCount").value(expected));
            }
        }
        list("ALL").andExpect(jsonPath("$.words.length()").value(1));
    }

    @Test
    void reviewsFollowSm2AndOnlyForTheOwner() throws Exception {
        long id = saveId(body(article, first, "Preise", null));

        review(userId, id, "{\"grade\":5}").andExpect(status().isOk())
                .andExpect(jsonPath("$.repetitions").value(1))
                .andExpect(jsonPath("$.intervalDays").value(1))
                .andExpect(jsonPath("$.ease").value(2.6));
        // after one good review, each button shows the interval SM-2 would give next
        list("ALL").andExpect(jsonPath("$.words[0].nextReview.againDays").value(1))
                .andExpect(jsonPath("$.words[0].nextReview.hardDays").value(6))
                .andExpect(jsonPath("$.words[0].nextReview.goodDays").value(6))
                .andExpect(jsonPath("$.words[0].nextReview.easyDays").value(6))
                .andExpect(jsonPath("$.words[0].savedAt").isNotEmpty());
        review(userId, id, "{\"grade\":4}").andExpect(jsonPath("$.intervalDays").value(6))
                .andExpect(jsonPath("$.repetitions").value(2));
        review(userId, id, "{\"grade\":1}").andExpect(jsonPath("$.repetitions").value(0))
                .andExpect(jsonPath("$.intervalDays").value(1));

        assertThat(jdbc.queryForObject("SELECT due_at > now() + interval '23 hours' AND last_reviewed_at IS NOT NULL "
                + "FROM vocabulary_progress WHERE id = ?", Boolean.class, id)).isTrue();
        list("DUE").andExpect(jsonPath("$.words.length()").value(0)).andExpect(jsonPath("$.dueCount").value(0));

        isProblem(review(userId, id, "{\"grade\":6}"), 400);
        isProblem(review(userId, id, "{}"), 400);
        isProblem(review(UUID.randomUUID(), id, "{\"grade\":3}"), 404);
    }

    @Test
    void rejectsWordsThatCannotBeSaved() throws Exception {
        isProblem(save(userId, body(article, first, "Die", "der")), 422);       // stop word: no vocabulary item
        isProblem(save(userId, body(article, first, "steigen", "steigen")), 400); // not in that sentence
        isProblem(save(userId, body(otherArticle, first, "Preise", null)), 404); // sentence of another article
        isProblem(save(userId, body(999999, first, "Preise", null)), 404);
        isProblem(save(userId, "{\"sourceContentItemId\":1}"), 400);
        assertThat(jdbc.queryForObject("SELECT count(*) FROM vocabulary_progress", Integer.class)).isZero();
    }
}
