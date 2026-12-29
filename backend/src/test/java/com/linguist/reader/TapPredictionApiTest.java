package com.linguist.reader;

import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.contains;
import static org.hamcrest.Matchers.empty;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.jwt;
import static org.springframework.security.test.web.servlet.setup.SecurityMockMvcConfigurers.springSecurity;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import java.util.List;
import java.util.UUID;

import org.junit.jupiter.api.AfterEach;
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

import com.linguist.TestData;
import com.linguist.TestcontainersConfiguration;

/** Recording taps (only with the learner's consent), and marking and preloading words by the trained model. */
@SpringBootTest
@ActiveProfiles("test")
@Import(TestcontainersConfiguration.class)
class TapPredictionApiTest {

    @Autowired WebApplicationContext context;
    @Autowired JdbcTemplate jdbc;
    @MockitoBean(answers = Answers.RETURNS_DEEP_STUBS) ChatClient chatClient;
    @MockitoBean EmbeddingModel embeddingModel;

    MockMvc mvc;
    UUID userId;
    long article, earlier, first, second;
    long einfuehren, zoll, haus;

    @BeforeEach
    void setUp() throws Exception {
        mvc = MockMvcBuilders.webAppContextSetup(context).apply(springSecurity()).build();
        jdbc.execute("TRUNCATE users, content_items, vocabulary_items, tap_models, llm_cache RESTART IDENTITY CASCADE");
        jdbc.update("DELETE FROM sources WHERE name = 'Test'");
        long source = TestData.source(jdbc, "de");
        article = TestData.article(jdbc, source, "de", "Neue Regeln", "B1", "READY", "1 day",
                "Die Regierung will im kommenden Jahr neue Zölle einführen. Das alte Haus steht seit vielen Jahren dort am Fluss.");
        earlier = TestData.article(jdbc, source, "de", "Früher", "B1", "READY", "2 days", "Das Haus ist alt.");
        zoll = TestData.word(jdbc, article, 0, "Zoll", "NOUN", 9_000, "Zölle");
        einfuehren = TestData.word(jdbc, article, 0, "einführen", "VERB", 3_000, "einführen");
        haus = TestData.word(jdbc, article, 1, "Haus", "NOUN", 200, "Haus");
        TestData.word(jdbc, earlier, 0, "Haus", "NOUN", 200, "Haus");
        first = sentence(article, 0);
        second = sentence(article, 1);
        userId = learner();
    }

    /** Other test classes share this database and expect the rule. */
    @AfterEach
    void removeModels() {
        jdbc.update("DELETE FROM tap_models");
    }

    long sentence(long articleId, int position) {
        return jdbc.queryForObject("SELECT id FROM content_sentences WHERE content_item_id = ? AND position = ?",
                Long.class, articleId, position);
    }

    UUID learner() throws Exception {
        UUID id = UUID.randomUUID();
        call(id, put("/api/me/profile"), """
                {"explanationLanguage":"en","interests":["news"],"dailyGoalMinutes":15}""").andExpect(status().isOk());
        call(id, post("/api/me/languages"), """
                {"targetLanguage":"de","cefrLevel":"B1"}""").andExpect(status().isCreated());
        return id;
    }

    ResultActions call(UUID user, MockHttpServletRequestBuilder request, String body) throws Exception {
        if (body != null) {
            request.contentType(MediaType.APPLICATION_JSON).content(body);
        }
        return mvc.perform(request.with(jwt().jwt(j -> j.subject(user.toString())
                .claim("email", user + "@example.com").audience(List.of("authenticated")))));
    }

    ResultActions share(UUID user, boolean on) throws Exception {
        return call(user, put("/api/me/tap-sharing"), "{\"enabled\":" + on + "}").andExpect(status().isOk());
    }

    ResultActions read(UUID user, long articleId, String seen, String taps) throws Exception {
        return call(user, post("/api/articles/" + articleId + "/reading"),
                "{\"seenSentenceIds\":[" + seen + "],\"taps\":[" + taps + "]}");
    }

    static String tap(long sentence, String word) {
        return "{\"sentenceId\":" + sentence + ",\"surfaceForm\":\"" + word + "\"}";
    }

    int rows(String table) {
        return jdbc.queryForObject("SELECT count(*) FROM " + table, Integer.class);
    }

    /** A model that only looks at the given inputs. */
    void model(double threshold, String weights) {
        jdbc.update("""
                INSERT INTO tap_models (base_rate, threshold, weights, metrics, active)
                VALUES (0.1, ?, CAST(? AS jsonb) || CAST(? AS jsonb), '{}', true)
                """, threshold, """
                {"bias":0,"beyond_level":0,"rank_gap":0,"length":0,"verb":0,"adjective":0,"adverb":0,"unknown_pos":0,
                 "learner_rate":0,"crowd_rate":0,"own_taps":0,"own_ignored":0,"saved":0}""", weights);
    }

    @Test
    void nothingIsRecordedUntilTheLearnerAgrees() throws Exception {
        call(userId, get("/api/me"), null).andExpect(jsonPath("$.profile.shareTaps").value(false));
        read(userId, article, "" + first, tap(first, "Zölle")).andExpect(status().isNoContent());
        assertThat(rows("sentences_seen") + rows("word_taps")).isZero();

        share(userId, true).andExpect(jsonPath("$.shareTaps").value(true));
        read(userId, article, "" + second, tap(first, "zölle") + "," + tap(first, "Regierung")).andExpect(status().isNoContent());
        read(userId, article, "" + second, tap(first, "Zölle")).andExpect(status().isNoContent());
        assertThat(jdbc.queryForList("SELECT sentence_id FROM sentences_seen ORDER BY 1", Long.class))
                .as("a tapped word's sentence counts as seen").containsExactly(first, second);
        assertThat(jdbc.queryForList("SELECT cefr_level FROM sentences_seen", String.class)).containsOnly("B1");
        assertThat(jdbc.queryForList("SELECT vocabulary_item_id FROM word_taps", Long.class)).containsExactly(zoll);
    }

    @Test
    void turningSharingOffDeletesOnlyThisLearnersTaps() throws Exception {
        UUID other = learner();
        for (UUID user : List.of(userId, other)) {
            share(user, true);
            read(user, article, "" + second, tap(first, "Zölle")).andExpect(status().isNoContent());
        }
        share(userId, false).andExpect(jsonPath("$.shareTaps").value(false));
        for (String table : List.of("sentences_seen", "word_taps")) {
            assertThat(jdbc.queryForList("SELECT DISTINCT user_id FROM " + table, UUID.class)).containsExactly(other);
        }
    }

    @Test
    void sentencesOfOtherArticlesAreIgnoredAndBadRequestsRefused() throws Exception {
        share(userId, true);
        read(userId, article, "" + sentence(earlier, 0), tap(sentence(earlier, 0), "Haus")).andExpect(status().isNoContent());
        assertThat(rows("sentences_seen") + rows("word_taps")).isZero();
        read(userId, article, "-1", "").andExpect(status().isBadRequest());
        read(userId, article, "", tap(first, " ")).andExpect(status().isBadRequest());
        read(userId, 9_999, "1", "").andExpect(status().isNotFound());
        call(userId, put("/api/me/tap-sharing"), "{}").andExpect(status().isBadRequest());
        call(UUID.randomUUID(), put("/api/me/tap-sharing"), "{\"enabled\":true}").andExpect(status().isNotFound());
    }

    @Test
    void withoutAModelTheRuleMarksAndPreloadsNewWords() throws Exception {
        call(userId, get("/api/articles/" + article), null)
                .andExpect(jsonPath("$.sentences[0].newWords.length()").value(1))
                .andExpect(jsonPath("$.sentences[1].newWords").value(empty()));
        // Zölle is in a sentence that is replaced by an easier version (over 5% new words), so it is not preloaded.
        call(userId, get("/api/articles/" + article), null)
                .andExpect(jsonPath("$.sentences[0].tooHard").value(true)).andExpect(jsonPath("$.preload").value(empty()));
    }

    @Test
    void theModelMarksWordsOtherLearnersLookedUpAndPreloadsThem() throws Exception {
        model(0.6, "{\"crowd_rate\": 2}");
        call(userId, get("/api/articles/" + article), null)
                .andExpect(jsonPath("$.sentences[*].newWords[*]").value(empty()));

        for (int i = 0; i < 3; i++) {
            UUID other = learner();
            share(other, true);
            read(other, earlier, "", tap(sentence(earlier, 0), "Haus")).andExpect(status().isNoContent());
        }
        call(userId, get("/api/articles/" + article), null)
                .andExpect(jsonPath("$.sentences[0].newWords").value(empty()))
                .andExpect(jsonPath("$.sentences[1].newWords[0].start").value("Das alte ".length()))
                .andExpect(jsonPath("$.sentences[0].tooHard").value(true)) // still by the rule
                .andExpect(jsonPath("$.preload[*].surfaceForm").value(contains("Haus")))
                .andExpect(jsonPath("$.preload[0].sentenceId").value((int) second));

        jdbc.update("""
                INSERT INTO vocabulary_progress (user_id, vocabulary_item_id, interval_days) VALUES (?, ?, 21)
                """, userId, haus);
        call(userId, get("/api/articles/" + article), null).andExpect(jsonPath("$.sentences[1].newWords").value(empty()));
    }

    @Test
    void theLearnersOwnTapsInOtherArticlesCountButNotInThisOne() throws Exception {
        model(0.6, "{\"own_taps\": 2}");
        share(userId, true);
        read(userId, article, "", tap(second, "Haus"));
        call(userId, get("/api/articles/" + article), null).andExpect(jsonPath("$.sentences[1].newWords").value(empty()));
        read(userId, earlier, "", tap(sentence(earlier, 0), "Haus"));
        call(userId, get("/api/articles/" + article), null)
                .andExpect(jsonPath("$.sentences[1].newWords.length()").value(1));
    }

    @Test
    void nothingIsPreloadedOnceHalfOfTodaysCallsAreUsed() throws Exception {
        model(0, "{}");
        call(userId, get("/api/articles/" + article), null).andExpect(jsonPath("$.preload.length()").value(1));
        jdbc.update("INSERT INTO ai_usage (user_id, day, calls) VALUES (?, (now() AT TIME ZONE 'utc')::date, 100)", userId);
        call(userId, get("/api/articles/" + article), null).andExpect(jsonPath("$.preload").value(empty()));
    }

    @Test
    void aModelWithOtherInputsIsNotUsed() throws Exception {
        model(0, "{\"shoe_size\": 1}");
        call(userId, get("/api/articles/" + article), null)
                .andExpect(jsonPath("$.sentences[0].newWords.length()").value(1))
                .andExpect(jsonPath("$.sentences[1].newWords").value(empty()));
    }
}
