package com.linguist.reader;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.when;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.jwt;
import static org.springframework.security.test.web.servlet.setup.SecurityMockMvcConfigurers.springSecurity;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import java.util.Arrays;
import java.util.List;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicInteger;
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

import com.linguist.TestcontainersConfiguration;
import com.linguist.ai.ReaderAiDtos.ArticleSummary;
import com.linguist.TestData;
import com.linguist.ai.ReaderAiDtos.Example;
import com.linguist.ai.ReaderAiDtos.KeyWord;
import com.linguist.ai.ReaderAiDtos.SentenceExplanation;
import com.linguist.ai.ReaderAiDtos.WordMeaning;
import com.linguist.ai.SentenceSimplifier;

/** Reader endpoints through the real security chain, database and llm_cache; only the models are mocked. */
@SpringBootTest
@ActiveProfiles("test")
@Import(TestcontainersConfiguration.class)
class ArticleApiTest {

    static final SentenceExplanation EXPLANATION = new SentenceExplanation("The railway raises prices.",
            "Simple main clause.", List.of(new KeyWord("erhöht", "erhöhen", "raises", null)), null);
    static final WordMeaning WORD = new WordMeaning("Preis", "noun", "masculine", "price", List.of("prize"),
            new Example("Der Preis ist hoch.", "The price is high."), "A2",
            List.of(), "The railway is raising prices.", "Preis sounds like price.");

    @Autowired WebApplicationContext context;
    @Autowired JdbcTemplate jdbc;
    @MockitoBean(answers = Answers.RETURNS_DEEP_STUBS) ChatClient chatClient;
    @MockitoBean EmbeddingModel embeddingModel;

    MockMvc mvc;
    UUID userId;
    long articleId;
    long[] sentenceIds;

    @BeforeEach
    void setUp() {
        mvc = MockMvcBuilders.webAppContextSetup(context).apply(springSecurity()).build();
        jdbc.execute("TRUNCATE users, content_items, llm_cache, vector_store RESTART IDENTITY CASCADE");
        jdbc.update("DELETE FROM sources WHERE name = 'Test'");
        userId = UUID.randomUUID();
        float[] vector = new float[1024];
        Arrays.fill(vector, 0.01f);
        when(embeddingModel.embed(anyString())).thenReturn(vector);
        when(embeddingModel.dimensions()).thenReturn(1024);

        long sourceId = jdbc.queryForObject("INSERT INTO sources (name, feed_url, lang) "
                + "VALUES ('Test', 'https://test.example/rss', 'de') RETURNING id", Long.class);
        articleId = insertArticle(sourceId, "https://test.example/bahn", "READY",
                "Fahren wird teurer.", "Die Bahn erhöht die Preise.", "Kunden sind verärgert.");
        sentenceIds = jdbc.queryForList("SELECT id FROM content_sentences WHERE content_item_id = ? ORDER BY position",
                Long.class, articleId).stream().mapToLong(Long::longValue).toArray();
    }

    long insertArticle(long sourceId, String url, String status, String... sentences) {
        long id = jdbc.queryForObject("""
                INSERT INTO content_items (source_id, url, title, original_lang, published_at, clean_text,
                                           content_hash, cefr_estimate, status)
                VALUES (?, ?, 'Bahn wird teurer', 'de', '2026-11-20T08:00:00Z', ?, ?, 'B1', ?) RETURNING id
                """, Long.class, sourceId, url, String.join(" ", sentences),
                String.format("%64s", Integer.toHexString(url.hashCode())).replace(' ', '0'), status);
        for (int i = 0; i < sentences.length; i++) {
            jdbc.update("INSERT INTO content_sentences (content_item_id, position, text, char_start, char_end) "
                    + "VALUES (?, ?, ?, 0, ?)", id, i, sentences[i], sentences[i].length());
        }
        return id;
    }

    MockHttpServletRequestBuilder as(UUID id, MockHttpServletRequestBuilder request) {
        return request.with(jwt().jwt(j -> j.subject(id.toString()).claim("email", id + "@example.com")
                .audience(List.of("authenticated"))));
    }

    ResultActions postJson(UUID user, String path, String json) throws Exception {
        return mvc.perform(as(user, post(path)).contentType(MediaType.APPLICATION_JSON).content(json));
    }

    static void isProblem(ResultActions result, int status) throws Exception {
        result.andExpect(status().is(status))
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_PROBLEM_JSON));
    }

    @SuppressWarnings("unchecked")
    ChatClient.CallResponseSpec modelCall() {
        return chatClient.prompt().user(any(Consumer.class)).call();
    }

    /** Answers every explanation request with result and counts how often the model was asked. */
    AtomicInteger countCalls(SentenceExplanation result) {
        AtomicInteger calls = new AtomicInteger();
        when(modelCall().entity(SentenceExplanation.class)).thenAnswer(inv -> {
            calls.incrementAndGet();
            return result;
        });
        return calls;
    }

    // ------------------------------------------------------------------ article

    @Test
    void requestsWithoutTokenGet401() throws Exception {
        isProblem(mvc.perform(get("/api/articles/" + articleId)), 401);
        isProblem(mvc.perform(post("/api/articles/" + articleId + "/explain-sentence")
                .contentType(MediaType.APPLICATION_JSON).content("{\"sentenceId\":1}")), 401);
    }

    @Test
    void returnsTheArticleWithSourceAndSentenceIds() throws Exception {
        mvc.perform(as(userId, get("/api/articles/" + articleId)))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.id").value(articleId))
                .andExpect(jsonPath("$.title").value("Bahn wird teurer"))
                .andExpect(jsonPath("$.language").value("de"))
                .andExpect(jsonPath("$.source.name").value("Test"))
                .andExpect(jsonPath("$.publishedAt").value("2026-11-20T08:00:00Z"))
                .andExpect(jsonPath("$.cefrEstimate").value("B1"))
                .andExpect(jsonPath("$.sentences.length()").value(3))
                .andExpect(jsonPath("$.sentences[1].id").value(sentenceIds[1]))
                .andExpect(jsonPath("$.sentences[1].position").value(1))
                .andExpect(jsonPath("$.sentences[1].text").value("Die Bahn erhöht die Preise."));
    }

    @Test
    void marksTheWordsThatAreProbablyNewToTheLearner() throws Exception {
        // No profile: level B1 by default, so the 4000 most frequent words count as known.
        TestData.word(jdbc, articleId, 1, "erhöhen", "VERB", 3000, "erhöht");
        TestData.word(jdbc, articleId, 1, "Preis", "NOUN", 9000, "Preise");
        mvc.perform(as(userId, get("/api/articles/" + articleId)))
                .andExpect(jsonPath("$.sentences[0].newWords.length()").value(0))
                .andExpect(jsonPath("$.sentences[1].newWords.length()").value(1))
                .andExpect(jsonPath("$.sentences[1].newWords[0].start").value(20))
                .andExpect(jsonPath("$.sentences[1].newWords[0].end").value(26));
    }

    @Test
    void unknownOrUnprocessedArticlesAre404() throws Exception {
        isProblem(mvc.perform(as(userId, get("/api/articles/999999"))), 404);
        long sourceId = jdbc.queryForObject("SELECT id FROM sources WHERE name = 'Test'", Long.class);
        long ingested = insertArticle(sourceId, "https://test.example/neu", "INGESTED", "Neu.");
        isProblem(mvc.perform(as(userId, get("/api/articles/" + ingested))), 404);
    }

    // ------------------------------------------------------------------ explain sentence

    @Test
    void explainsASentenceOnceAndServesRepeatsFromTheCache() throws Exception {
        AtomicInteger calls = countCalls(EXPLANATION);
        String body = "{\"sentenceId\":" + sentenceIds[1] + "}";

        for (int i = 0; i < 2; i++) {
            postJson(userId, "/api/articles/" + articleId + "/explain-sentence", body)
                    .andExpect(status().isOk())
                    .andExpect(jsonPath("$.translation").value("The railway raises prices."))
                    .andExpect(jsonPath("$.keyWords[0].lemma").value("erhöhen"));
        }

        assertThat(calls).hasValue(1);
        assertThat(jdbc.queryForObject("SELECT model FROM llm_cache WHERE operation = 'explain_sentence'", String.class))
                .isEqualTo("nvidia/nemotron-3.5-lightning-30b-a3b");
    }

    @Test
    void aLearnerWithAnotherLevelGetsTheirOwnExplanation() throws Exception {
        AtomicInteger calls = countCalls(EXPLANATION);
        String body = "{\"sentenceId\":" + sentenceIds[1] + "}";
        postJson(userId, "/api/articles/" + articleId + "/explain-sentence", body).andExpect(status().isOk());

        UUID advanced = UUID.randomUUID();
        postJson(advanced, "/api/me/languages", "{\"targetLanguage\":\"de\",\"cefrLevel\":\"C1\"}")
                .andExpect(status().isCreated());
        postJson(advanced, "/api/articles/" + articleId + "/explain-sentence", body).andExpect(status().isOk());

        assertThat(calls).hasValue(2);
        assertThat(jdbc.queryForObject("SELECT count(*) FROM llm_cache", Integer.class)).isEqualTo(2);
    }

    @Test
    void sentenceMustBelongToTheArticle() throws Exception {
        long sourceId = jdbc.queryForObject("SELECT id FROM sources WHERE name = 'Test'", Long.class);
        long other = insertArticle(sourceId, "https://test.example/anders", "ENRICHED", "Anders.");
        isProblem(postJson(userId, "/api/articles/" + other + "/explain-sentence",
                "{\"sentenceId\":" + sentenceIds[0] + "}"), 404);
        isProblem(postJson(userId, "/api/articles/" + articleId + "/explain-sentence", "{}"), 400);
    }

    @Test
    void invalidModelOutputTwiceIs502Problem() throws Exception {
        when(modelCall().entity(SentenceExplanation.class)).thenReturn(new SentenceExplanation("", "", List.of(), null));

        isProblem(postJson(userId, "/api/articles/" + articleId + "/explain-sentence",
                "{\"sentenceId\":" + sentenceIds[1] + "}"), 502);
        assertThat(jdbc.queryForObject("SELECT count(*) FROM llm_cache", Integer.class)).isZero();
    }

    // ------------------------------------------------------------------ word and summary

    @Test
    void explainsAWordFromTheSentence() throws Exception {
        when(modelCall().entity(WordMeaning.class)).thenReturn(WORD);
        jdbc.update("INSERT INTO vocabulary_items (lang, lemma, pos, gender) VALUES ('de', 'preis', 'NOUN', 'masculine') "
                + "ON CONFLICT (lang, lemma, pos) DO UPDATE SET gender = EXCLUDED.gender");

        postJson(userId, "/api/articles/" + articleId + "/word",
                "{\"surfaceForm\":\"Preise\",\"sentenceId\":" + sentenceIds[1] + "}")
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.lemma").value("Preis"))
                .andExpect(jsonPath("$.gender").value("masculine"))
                .andExpect(jsonPath("$.example.translation").value("The price is high."))
                .andExpect(jsonPath("$.cefrLevel").value("A2"));
    }

    @Test
    void wordMustOccurInTheSentence() throws Exception {
        String path = "/api/articles/" + articleId + "/word";
        isProblem(postJson(userId, path, "{\"surfaceForm\":\"Auto\",\"sentenceId\":" + sentenceIds[1] + "}"), 400);
        isProblem(postJson(userId, path, "{\"surfaceForm\":\"Bah\",\"sentenceId\":" + sentenceIds[1] + "}"), 400);
        isProblem(postJson(userId, path, "{\"surfaceForm\":\"\",\"sentenceId\":" + sentenceIds[1] + "}"), 400);
    }

    @Test
    void summarizesTheArticle() throws Exception {
        when(modelCall().entity(ArticleSummary.class)).thenReturn(new ArticleSummary("Train prices rise.", "Die Bahn wird teurer."));

        mvc.perform(as(userId, get("/api/articles/" + articleId + "/summary")))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.summary").value("Train prices rise."))
                .andExpect(jsonPath("$.simplifiedVersion").value("Die Bahn wird teurer."));
    }

    @Test
    void easierSentencesCanBeReadTappedSavedAndMarkedKnown() throws Exception {
        postJson(userId, "/api/articles/" + articleId + "/easier", "{\"sentenceIds\":[]}").andExpect(status().isBadRequest());
        // "Kunden sind verärgert.": 1 new word in 3; the other sentences have none
        TestData.word(jdbc, articleId, 2, "verärgert", "ADJ", 30_000, "verärgert");
        TestData.word(jdbc, articleId, 2, "kunde", "NOUN", 500, "Kunden");
        jdbc.update("INSERT INTO vocabulary_items (lang, lemma, pos, frequency_rank) VALUES ('de', 'böse', 'ADJ', 25000) "
                + "ON CONFLICT DO NOTHING"); // the first rewrite is no easier
        mvc.perform(as(userId, get("/api/articles/" + articleId)))
                .andExpect(jsonPath("$.sentences[0].tooHard").value(false))
                .andExpect(jsonPath("$.sentences[2].tooHard").value(true));

        ChatClient.CallResponseSpec model = modelCall(); // one deep stub for all three answers
        when(model.entity(SentenceSimplifier.Rewrites.class)).thenReturn(new SentenceSimplifier.Rewrites(
                List.of(new SentenceSimplifier.Rewrite(1, "Die Kunden sind böse."))),
                new SentenceSimplifier.Rewrites(List.of(new SentenceSimplifier.Rewrite(1, "Die Kunden sind teurer."))));
        when(model.entity(SentenceSimplifier.MeaningCheck.class))
                .thenReturn(new SentenceSimplifier.MeaningCheck(List.of(
                        new SentenceSimplifier.Verdict(1, "Customers are angry.", "Customers are angry.", "same"))));
        String body = postJson(userId, "/api/articles/" + articleId + "/easier",
                "{\"sentenceIds\":[%d,%d]}".formatted(sentenceIds[0], sentenceIds[2])).andExpect(status().isOk())
                .andExpect(jsonPath("$.sentences.length()").value(1))
                .andExpect(jsonPath("$.sentences[0].sentenceId").value(sentenceIds[2]))
                .andExpect(jsonPath("$.sentences[0].text").value("Die Kunden sind teurer."))
                .andExpect(jsonPath("$.sentences[0].newWords.length()").value(0))
                .andReturn().getResponse().getContentAsString();
        String key = com.jayway.jsonpath.JsonPath.read(body, "$.sentences[0].easierKey");

        when(model.entity(WordMeaning.class)).thenReturn(WORD);
        String word = "\"surfaceForm\":\"teurer\",\"sentenceId\":" + sentenceIds[2];
        postJson(userId, "/api/articles/" + articleId + "/word", "{" + word + "}").andExpect(status().isBadRequest());
        postJson(userId, "/api/articles/" + articleId + "/word", "{" + word + ",\"easierKey\":\"" + key + "\"}")
                .andExpect(status().isOk());
        postJson(userId, "/api/articles/" + articleId + "/word",
                "{" + word + ",\"easierKey\":\"" + "0".repeat(64) + "\"}").andExpect(status().isNotFound());
        postJson(userId, "/api/vocabulary", "{\"surfaceForm\":\"Kunden\",\"lemma\":\"Kunde\",\"sentenceId\":"
                + sentenceIds[2] + ",\"sourceContentItemId\":" + articleId + ",\"easierKey\":\"" + key + "\"}")
                .andExpect(status().isCreated()).andExpect(jsonPath("$.meaning").doesNotExist());

        String known = "{\"surfaceForm\":\"verärgert\",\"sentenceId\":" + sentenceIds[2]
                + ",\"sourceContentItemId\":" + articleId + "}";
        postJson(userId, "/api/vocabulary/known", known).andExpect(status().isNoContent());
        postJson(userId, "/api/vocabulary/known", known).andExpect(status().isNoContent()); // again: no conflict
        mvc.perform(as(userId, get("/api/articles/" + articleId)))
                .andExpect(jsonPath("$.sentences[2].newWords.length()").value(0))
                .andExpect(jsonPath("$.sentences[2].tooHard").value(false));
    }
}
