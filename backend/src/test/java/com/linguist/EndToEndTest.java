package com.linguist;

import static com.linguist.ai.LessonFixtures.ARTICLE;
import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.not;
import static org.hamcrest.Matchers.hasItem;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.when;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.jwt;
import static org.springframework.security.test.web.servlet.setup.SecurityMockMvcConfigurers.springSecurity;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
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
import org.springframework.test.web.servlet.request.MockHttpServletRequestBuilder;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.web.context.WebApplicationContext;

import com.jayway.jsonpath.JsonPath;
import com.linguist.ai.LessonDtos.Lesson;
import com.linguist.ai.LessonFixtures;
import com.linguist.ai.ReaderAiDtos.KeyWord;
import com.linguist.ai.ReaderAiDtos.SentenceExplanation;

/**
 * One learner's way through the app over HTTP, against a real Postgres + pgvector (Testcontainers).
 * Only the model is mocked: ChatClient answers, and EmbeddingModel returns a fixed vector.
 */
@SpringBootTest
@ActiveProfiles("test")
@Import(TestcontainersConfiguration.class)
class EndToEndTest {

    @Autowired WebApplicationContext context;
    @Autowired JdbcTemplate jdbc;
    @MockitoBean(answers = Answers.RETURNS_DEEP_STUBS) ChatClient chatClient;
    @MockitoBean EmbeddingModel embeddingModel;

    MockMvc mvc;
    UUID userId = UUID.randomUUID();
    long railway, election;

    @BeforeEach
    @SuppressWarnings("unchecked")
    void setUp() {
        mvc = MockMvcBuilders.webAppContextSetup(context).apply(springSecurity()).build();
        jdbc.execute("TRUNCATE users, content_items, vocabulary_items, vector_store, llm_cache "
                + "RESTART IDENTITY CASCADE");
        jdbc.update("DELETE FROM sources WHERE name = 'Test'");

        // What the pipeline would have produced: two READY German articles with chunks.
        long source = TestData.source(jdbc, "de");
        railway = TestData.article(jdbc, source, "de", "Bahn wird teurer", "B1", "READY", "2 hours", ARTICLE);
        election = TestData.article(jdbc, source, "de", "Wahl in Bayern", "B2", "READY", "1 hour",
                "In Bayern wird gewählt. Die Umfragen sind knapp.");
        TestData.chunk(jdbc, railway, "de", "B1", TestData.axis(0));
        TestData.chunk(jdbc, election, "de", "B2", TestData.axis(1));
        long sentence = jdbc.queryForObject("SELECT id FROM content_sentences WHERE content_item_id = ? "
                + "AND position = 1", Long.class, railway);
        long kunde = jdbc.queryForObject("INSERT INTO vocabulary_items (lang, lemma, pos, frequency_rank) "
                + "VALUES ('de', 'kunde', 'NOUN', 2500) RETURNING id", Long.class);
        jdbc.update("INSERT INTO content_vocabulary (content_item_id, vocabulary_item_id, sentence_id, surface_form, "
                + "char_start, char_end) VALUES (?, ?, ?, 'Kunden', 6, 12)", railway, kunde, sentence);

        // Interests ("transport") embed close to the railway article.
        when(embeddingModel.embed(anyString())).thenReturn(TestData.axis(0));
        when(embeddingModel.dimensions()).thenReturn(1024);
        ChatClient.CallResponseSpec call = chatClient.prompt().user(any(Consumer.class)).call();
        when(call.entity(SentenceExplanation.class)).thenReturn(new SentenceExplanation("The railway raises prices in January.", "Verb second.",
                        List.of(new KeyWord("erhöht", "erhöhen", "raises", null)), null));
        when(call.entity(Lesson.class)).thenReturn(LessonFixtures.valid());
    }

    MockHttpServletRequestBuilder as(MockHttpServletRequestBuilder request) {
        return request.with(jwt().jwt(j -> j.subject(userId.toString()).claim("email", userId + "@example.com")
                .audience(List.of("authenticated"))));
    }

    MockHttpServletRequestBuilder json(MockHttpServletRequestBuilder request, String body) {
        return as(request).contentType(MediaType.APPLICATION_JSON).content(body);
    }

    @Test
    void learnerOnboardsReadsAnArticleAndCompletesALesson() throws Exception {
        // 1. First request creates the user; no profile yet.
        mvc.perform(as(get("/api/me"))).andExpect(status().isOk())
                .andExpect(jsonPath("$.user.id").value(userId.toString()))
                .andExpect(jsonPath("$.profile").doesNotExist());

        // 2. Onboarding: profile (interests get embedded once) and German at B1.
        mvc.perform(json(put("/api/me/profile"),
                        "{\"explanationLanguage\":\"en\",\"interests\":[\"transport\"],\"dailyGoalMinutes\":15}"))
                .andExpect(status().isOk());
        mvc.perform(json(post("/api/me/languages"), "{\"targetLanguage\":\"de\",\"cefrLevel\":\"B1\"}"))
                .andExpect(status().isCreated());
        assertThat(jdbc.queryForObject("SELECT embedding_model FROM learner_profiles WHERE user_id = ?",
                String.class, userId)).isEqualTo(TestData.EMBEDDING_MODEL);

        // 3. Feed: the railway article matches the interests and comes first.
        mvc.perform(as(get("/api/feed?lang=de"))).andExpect(status().isOk())
                .andExpect(jsonPath("$.items[0].id").value(railway))
                .andExpect(jsonPath("$.items[0].teaser").value("Die Bahn erhöht im Januar die Preise."))
                .andExpect(jsonPath("$.items.length()").value(2));

        // 4. Open the article.
        String article = mvc.perform(as(get("/api/articles/" + railway))).andExpect(status().isOk())
                .andExpect(jsonPath("$.sentences.length()").value(5))
                .andReturn().getResponse().getContentAsString();
        long firstSentence = ((Number) JsonPath.read(article, "$.sentences[0].id")).longValue();

        // 5. Explain a sentence.
        mvc.perform(json(post("/api/articles/" + railway + "/explain-sentence"), "{\"sentenceId\":" + firstSentence + "}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.translation").value("The railway raises prices in January."));

        // 6. Generate the lesson.
        String lesson = mvc.perform(as(post("/api/articles/" + railway + "/lesson"))).andExpect(status().isCreated())
                .andExpect(jsonPath("$.questions.length()").value(5))
                .andReturn().getResponse().getContentAsString();
        long lessonId = ((Number) JsonPath.read(lesson, "$.id")).longValue();

        // 7. Submit an attempt (LessonFixtures: correct indexes 0,1,2,3,0; blanks Kunden, günstiger).
        mvc.perform(json(post("/api/lessons/" + lessonId + "/attempt"),
                        "{\"answers\":{\"questions\":[0,1,2,3,1],\"fillInBlank\":[\"Kunden\",\"günstiger\"]}}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.correct").value(6))
                .andExpect(jsonPath("$.total").value(7));

        // The opened article has left the feed; everything was stored.
        mvc.perform(as(get("/api/feed?lang=de")))
                .andExpect(jsonPath("$.items[*].id").value(not(hasItem((int) railway))))
                .andExpect(jsonPath("$.items[0].id").value(election));
        assertThat(jdbc.queryForObject("SELECT count(*) FROM article_views WHERE user_id = ?", Integer.class, userId))
                .isEqualTo(1);
        assertThat(jdbc.queryForObject("SELECT count(*) FROM llm_cache WHERE operation = 'explain_sentence'",
                Integer.class)).isEqualTo(1);
        assertThat(jdbc.queryForObject("SELECT count(*) FROM lesson_attempts WHERE user_id = ?", Integer.class, userId))
                .isEqualTo(1);
    }
}
