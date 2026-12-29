package com.linguist.content;

import static com.linguist.TestData.axis;
import static org.hamcrest.Matchers.contains;
import static org.hamcrest.Matchers.hasSize;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.jwt;
import static org.springframework.security.test.web.servlet.setup.SecurityMockMvcConfigurers.springSecurity;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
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
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.web.context.WebApplicationContext;

import com.linguist.TestData;
import com.linguist.TestcontainersConfiguration;

/** The same story from several sources: GET /api/articles/{id}/versions, and one entry per story in the feed. */
@SpringBootTest
@ActiveProfiles("test")
@Import(TestcontainersConfiguration.class)
class StoryVersionsApiTest {

    @Autowired WebApplicationContext context;
    @Autowired JdbcTemplate jdbc;
    @MockitoBean(answers = Answers.RETURNS_DEEP_STUBS) ChatClient chatClient;
    @MockitoBean EmbeddingModel embeddingModel;

    MockMvc mvc;
    final UUID userId = UUID.randomUUID();
    long hard, easy, middle, other;

    @BeforeEach
    void setUp() {
        mvc = MockMvcBuilders.webAppContextSetup(context).apply(springSecurity()).build();
        jdbc.execute("TRUNCATE users, content_items, vector_store RESTART IDENTITY CASCADE");
        jdbc.update("DELETE FROM sources WHERE name LIKE 'Test%'");
        hard = TestData.article(jdbc, source("Test Spiegel", "de"), "de", "Handelspakt besiegelt", "B1", "READY", "1 day",
                "Der weitreichende Handelspakt wurde besiegelt.");
        easy = TestData.article(jdbc, source("Test Tagesschau", "de"), "de", "Neuer Vertrag", "B1", "READY", "2 days",
                "Es gibt einen neuen Vertrag.");
        middle = TestData.article(jdbc, source("Test DW", "de"), "de", "Vertrag unterzeichnet", "B1", "READY", "1 day",
                "Beide haben den Vertrag unterzeichnet.");
        other = TestData.article(jdbc, source("Test DLF", "de"), "de", "Der Hund", "B1", "READY", "1 day",
                "Der Hund spielt im Park.");
        // New at B1: two words in the hard version, one in the middle one, none in the easy one.
        TestData.word(jdbc, hard, 0, "weitreichend", "ADJ", 20_000, "weitreichende");
        TestData.word(jdbc, hard, 0, "besiegeln", "VERB", 30_000, "besiegelt");
        TestData.word(jdbc, middle, 0, "unterzeichnen", "VERB", 9_000, "unterzeichnet");
        for (long id : List.of(hard, easy, middle)) {
            TestData.chunk(jdbc, id, "de", "B1", axis(0));
        }
        TestData.chunk(jdbc, other, "de", "B1", axis(1));
    }

    long source(String name, String lang) {
        return jdbc.queryForObject("INSERT INTO sources (name, feed_url, lang) VALUES (?, ?, ?) RETURNING id",
                Long.class, name, "https://test.example/" + name.replace(' ', '-') + "/" + lang, lang);
    }

    ResultActions call(String path) throws Exception {
        return mvc.perform(get(path).with(jwt().jwt(j -> j.subject(userId.toString())
                .claim("email", userId + "@example.com").audience(List.of("authenticated")))));
    }

    @Test
    void versionsGoFromEasyToHardForThisLearner() throws Exception {
        call("/api/articles/" + hard).andExpect(status().isOk());
        call("/api/articles/" + middle + "/versions")
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.versions[*].id").value(contains((int) easy, (int) middle, (int) hard)))
                .andExpect(jsonPath("$.versions[*].source").value(contains("Test Tagesschau", "Test DW", "Test Spiegel")))
                .andExpect(jsonPath("$.versions[*].knownPercent").value(contains(100, 80, 60)))
                .andExpect(jsonPath("$.versions[*].newWordCount").value(contains(0, 1, 2)))
                .andExpect(jsonPath("$.versions[*].opened").value(contains(false, false, true)));
    }

    @Test
    void theReaderTheListAndTheFeedShowTheSameReadingTime() throws Exception {
        jdbc.update("UPDATE content_items SET clean_text = repeat('Wort ', 160) WHERE id = ?", easy); // 150 a minute
        call("/api/feed?lang=de").andExpect(jsonPath("$.items[?(@.id == " + easy + ")].readingMinutes").value(2));
        call("/api/articles/" + easy).andExpect(jsonPath("$.readingMinutes").value(2));
        call("/api/articles/" + easy + "/versions").andExpect(jsonPath("$.versions[?(@.id == " + easy + ")].readingMinutes").value(2));
    }

    @Test
    void learnedWordsChangeTheOrder() throws Exception {
        jdbc.update("INSERT INTO users (id, email) VALUES (?, ?)", userId, userId + "@example.com");
        jdbc.update("""
                INSERT INTO vocabulary_progress (user_id, vocabulary_item_id, interval_days)
                SELECT ?, id, 30 FROM vocabulary_items WHERE lemma IN ('weitreichend', 'besiegeln')""", userId);
        jdbc.update("UPDATE content_items SET difficulty_score = 0.9 WHERE id = ?", hard);
        call("/api/articles/" + hard + "/versions") // easy and hard are both 100% known: the difficulty decides
                .andExpect(jsonPath("$.versions[*].id").value(contains((int) easy, (int) hard, (int) middle)));
    }

    @Test
    void aStoryNobodyElseHasGetsAnEmptyListAndAnUnknownOne404() throws Exception {
        call("/api/articles/" + other + "/versions").andExpect(status().isOk())
                .andExpect(jsonPath("$.versions").value(hasSize(0)));
        call("/api/articles/99999/versions").andExpect(status().isNotFound());
        mvc.perform(get("/api/articles/" + other + "/versions")).andExpect(status().isUnauthorized());
    }

    @Test
    void reportsDaysApartAreDifferentStories() throws Exception {
        jdbc.update("UPDATE content_items SET published_at = now() - interval '9 days' WHERE id = ?", easy);
        call("/api/articles/" + hard + "/versions")
                .andExpect(jsonPath("$.versions[*].id").value(contains((int) middle, (int) hard)));
    }

    @Test
    void storiesWithoutEmbeddingsAreMatchedByTheirWords() throws Exception {
        long a = TestData.article(jdbc, source("Test BBC", "hi"), "hi", "शेख़ हसीना की वापसी", "B1", "ENRICHED", "1 day",
                "शेख़ हसीना बांग्लादेश लौटेंगी।");
        long b = TestData.article(jdbc, source("Test NDTV", "hi"), "hi", "शेख हसीना लौटेंगी बांग्लादेश", "B1", "ENRICHED",
                "1 day", "हसीना की वापसी की तैयारी।");
        TestData.article(jdbc, source("Test Aaj Tak", "hi"), "hi", "कश्मीर में बर्फबारी", "B1", "ENRICHED", "1 day",
                "भारी बर्फबारी से रास्ते बंद।");
        call("/api/articles/" + a + "/versions").andExpect(jsonPath("$.versions.length()").value(2));
        call("/api/articles/" + b + "/versions").andExpect(jsonPath("$.versions.length()").value(2));
    }

    @Test
    void theFeedShowsAStoryOnceStartingWithTheEasiestUnreadVersion() throws Exception {
        call("/api/feed?lang=de") // other ranks first: newer than easy, and all its words are known
                .andExpect(jsonPath("$.items[*].id").value(contains((int) other, (int) easy)))
                .andExpect(jsonPath("$.items[*].sources").value(contains(1, 3)))
                .andExpect(jsonPath("$.items[*].openedVersions").value(contains(0, 0)))
                .andExpect(jsonPath("$.hasMore").value(false));
        call("/api/articles/" + easy).andExpect(status().isOk());
        call("/api/feed?lang=de&limit=1&page=1").andExpect(jsonPath("$.items[0].id").value((int) middle))
                .andExpect(jsonPath("$.items[0].sources").value(3))
                .andExpect(jsonPath("$.items[0].openedVersions").value(1));
    }
}
