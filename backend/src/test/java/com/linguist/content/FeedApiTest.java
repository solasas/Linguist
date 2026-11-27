package com.linguist.content;

import static com.linguist.TestData.axis;
import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.contains;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.jwt;
import static org.springframework.security.test.web.servlet.setup.SecurityMockMvcConfigurers.springSecurity;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import java.util.List;
import java.util.UUID;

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
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.web.context.WebApplicationContext;

import com.linguist.TestData;
import com.linguist.TestcontainersConfiguration;

/** GET /api/feed against the real database: ranking, exclusion of opened articles, paging, validation. */
@SpringBootTest
@ActiveProfiles("test")
@Import(TestcontainersConfiguration.class)
class FeedApiTest {

    @Autowired WebApplicationContext context;
    @Autowired JdbcTemplate jdbc;
    @MockitoBean(answers = Answers.RETURNS_DEEP_STUBS) ChatClient chatClient;
    @MockitoBean EmbeddingModel embeddingModel;

    MockMvc mvc;
    UUID userId;
    long interesting, inBand, farBelow, old;

    @BeforeEach
    void setUp() {
        mvc = MockMvcBuilders.webAppContextSetup(context).apply(springSecurity()).build();
        jdbc.execute("TRUNCATE users, content_items, vector_store RESTART IDENTITY CASCADE");
        jdbc.update("DELETE FROM sources WHERE name = 'Test'");

        long de = TestData.source(jdbc, "de");
        long fr = TestData.source(jdbc, "fr");
        // Learner: B1 in German, interests embedded along axis 0.
        interesting = TestData.article(jdbc, de, "de", "Neue Züge", "B1", "READY", "1 day",
                "Die Bahn kauft neue Züge. Sie fahren ab März.");
        inBand = TestData.article(jdbc, de, "de", "Wahl in Bayern", "B2", "READY", "1 day",
                "In Bayern wird gewählt. Die Umfragen sind knapp.");
        farBelow = TestData.article(jdbc, de, "de", "Der Hund", "A1", "READY", "1 minute",
                "Der Hund ist groß. Er spielt im Park.");
        old = TestData.article(jdbc, de, "de", "Alte Nachricht", "B1", "READY", "10 days",
                "Das ist alt. Niemand liest es.");
        long notReady = TestData.article(jdbc, de, "de", "Noch nicht fertig", "B1", "ENRICHED", "1 hour",
                "Noch kein Embedding.");
        long french = TestData.article(jdbc, fr, "fr", "Les trains", "B1", "READY", "1 hour",
                "Les trains sont en retard.");
        TestData.chunk(jdbc, interesting, "de", "B1", axis(0));
        TestData.chunk(jdbc, inBand, "de", "B2", axis(1));
        TestData.chunk(jdbc, farBelow, "de", "A1", axis(0));
        TestData.chunk(jdbc, old, "de", "B1", axis(1));
        TestData.chunk(jdbc, french, "fr", "B1", axis(0));
        assertThat(notReady).isPositive();

        userId = UUID.randomUUID();
        jdbc.update("INSERT INTO users (id, email) VALUES (?, ?)", userId, userId + "@example.com");
        jdbc.update("""
                INSERT INTO learner_profiles (user_id, explanation_lang, interface_lang, interests, daily_goal_minutes,
                                              interest_embedding, embedding_model)
                VALUES (?, 'en', 'en', '{transport}', 15, CAST(? AS vector), ?)
                """, userId, TestData.literal(axis(0)), TestData.EMBEDDING_MODEL);
        jdbc.update("INSERT INTO learner_languages (user_id, target_lang, cefr_level) VALUES (?, 'de', 'B1')", userId);
    }

    ResultActions feed(UUID user, String query) throws Exception {
        return mvc.perform(get("/api/feed" + query).with(jwt().jwt(j -> j.subject(user.toString())
                .claim("email", user + "@example.com").audience(List.of("authenticated")))));
    }

    static void isProblem(ResultActions result, int status) throws Exception {
        result.andExpect(status().is(status))
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_PROBLEM_JSON));
    }

    @Test
    void ranksByLevelFitInterestAndRecency() throws Exception {
        feed(userId, "?lang=de")
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.items[*].id").value(contains(
                        (int) interesting, (int) inBand, (int) old, (int) farBelow)))
                .andExpect(jsonPath("$.page").value(0))
                .andExpect(jsonPath("$.limit").value(20))
                .andExpect(jsonPath("$.hasMore").value(false))
                .andExpect(jsonPath("$.items[0].title").value("Neue Züge"))
                .andExpect(jsonPath("$.items[0].source").value("Test"))
                .andExpect(jsonPath("$.items[0].publishedAt").isNotEmpty())
                .andExpect(jsonPath("$.items[0].cefrEstimate").value("B1"))
                .andExpect(jsonPath("$.items[0].readingMinutes").value(1))
                .andExpect(jsonPath("$.items[0].teaser").value("Die Bahn kauft neue Züge."));
    }

    @Test
    void openedArticlesAreLeftOut() throws Exception {
        mvc.perform(get("/api/articles/" + interesting).with(jwt().jwt(j -> j.subject(userId.toString())
                .claim("email", userId + "@example.com").audience(List.of("authenticated")))))
                .andExpect(status().isOk());
        feed(userId, "?lang=de").andExpect(jsonPath("$.items[*].id").value(contains(
                (int) inBand, (int) old, (int) farBelow)));
        assertThat(jdbc.queryForObject("SELECT count(*) FROM article_views WHERE user_id = ?",
                Integer.class, userId)).isEqualTo(1);
        // another learner still sees it
        feed(UUID.randomUUID(), "?lang=de").andExpect(jsonPath("$.items.length()").value(4));
    }

    @Test
    void pagesThroughTheRanking() throws Exception {
        feed(userId, "?lang=de&limit=2&page=0")
                .andExpect(jsonPath("$.items[*].id").value(contains((int) interesting, (int) inBand)))
                .andExpect(jsonPath("$.hasMore").value(true));
        feed(userId, "?lang=de&limit=2&page=1")
                .andExpect(jsonPath("$.items[*].id").value(contains((int) old, (int) farBelow)))
                .andExpect(jsonPath("$.hasMore").value(false));
        feed(userId, "?lang=de&limit=2&page=5").andExpect(jsonPath("$.items.length()").value(0));
    }

    @Test
    void withoutAnInterestVectorRankingFallsBackToLevelAndRecency() throws Exception {
        // New learner, no profile: level B1 by default, no interest score. Equal scores: newer, then higher id.
        feed(UUID.randomUUID(), "?lang=fr").andExpect(jsonPath("$.items.length()").value(1));
        feed(UUID.randomUUID(), "?lang=de").andExpect(jsonPath("$.items[*].id").value(contains(
                (int) inBand, (int) interesting, (int) old, (int) farBelow)));
    }

    @Test
    void invalidRequestsGet400And401() throws Exception {
        isProblem(feed(userId, "?lang=en"), 400);
        isProblem(feed(userId, ""), 400);
        isProblem(feed(userId, "?lang=de&limit=0"), 400);
        isProblem(feed(userId, "?lang=de&limit=51"), 400);
        isProblem(feed(userId, "?lang=de&page=-1"), 400);
        isProblem(mvc.perform(get("/api/feed?lang=de")), 401);
    }
}
