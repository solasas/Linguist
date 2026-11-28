package com.linguist.lesson;

import static com.linguist.ai.LessonFixtures.ARTICLE;
import static com.linguist.ai.LessonFixtures.valid;
import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.containsString;
import static org.hamcrest.Matchers.not;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.when;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.jwt;
import static org.springframework.security.test.web.servlet.setup.SecurityMockMvcConfigurers.springSecurity;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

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
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.web.context.WebApplicationContext;

import com.jayway.jsonpath.JsonPath;
import com.linguist.TestcontainersConfiguration;
import com.linguist.ai.LessonDtos.Lesson;

/** Lesson endpoints through security, Hibernate jsonb mapping and the real database; the model is mocked. */
@SpringBootTest
@ActiveProfiles("test")
@Import(TestcontainersConfiguration.class)
class LessonApiTest {

    static final String ALL_CORRECT = """
            {"answers":{"questions":[0,1,2,3,0],"fillInBlank":["Kunden","günstiger"]}}""";

    @Autowired WebApplicationContext context;
    @Autowired JdbcTemplate jdbc;
    @MockitoBean(answers = Answers.RETURNS_DEEP_STUBS) ChatClient chatClient;
    @MockitoBean EmbeddingModel embeddingModel;

    MockMvc mvc;
    UUID userId;
    long articleId;
    AtomicInteger modelCalls;

    @BeforeEach
    @SuppressWarnings("unchecked")
    void setUp() {
        mvc = MockMvcBuilders.webAppContextSetup(context).apply(springSecurity()).build();
        jdbc.execute("TRUNCATE users, content_items, vocabulary_items, llm_cache RESTART IDENTITY CASCADE");
        jdbc.update("DELETE FROM sources WHERE name = 'Test'");
        userId = UUID.randomUUID();
        long sourceId = jdbc.queryForObject("INSERT INTO sources (name, feed_url, lang) "
                + "VALUES ('Test', 'https://test.example/rss', 'de') RETURNING id", Long.class);
        articleId = jdbc.queryForObject("""
                INSERT INTO content_items (source_id, url, title, original_lang, clean_text, content_hash,
                                           cefr_estimate, status)
                VALUES (?, 'https://test.example/bahn', 'Bahn wird teurer', 'de', ?, ?, 'B1', 'READY') RETURNING id
                """, Long.class, sourceId, ARTICLE, "b".repeat(64));
        String[] sentences = ARTICLE.split("(?<=\\.) ");
        for (int i = 0; i < sentences.length; i++) {
            long sentenceId = jdbc.queryForObject("INSERT INTO content_sentences (content_item_id, position, text, "
                    + "char_start, char_end) VALUES (?, ?, ?, 0, ?) RETURNING id", Long.class,
                    articleId, i, sentences[i], sentences[i].length());
            if (i == 1) {
                long kunde = jdbc.queryForObject("INSERT INTO vocabulary_items (lang, lemma, pos, frequency_rank) "
                        + "VALUES ('de', 'kunde', 'NOUN', 2500) RETURNING id", Long.class);
                jdbc.update("INSERT INTO content_vocabulary (content_item_id, vocabulary_item_id, sentence_id, "
                        + "surface_form, char_start, char_end) VALUES (?, ?, ?, 'Kunden', 6, 12)", articleId, kunde, sentenceId);
            }
        }
        modelCalls = new AtomicInteger();
        when(chatClient.prompt().user(any(Consumer.class)).call().entity(Lesson.class)).thenAnswer(inv -> {
            modelCalls.incrementAndGet();
            return valid();
        });
    }

    ResultActions as(UUID user, String path, String json) throws Exception {
        return mvc.perform(post(path).with(jwt().jwt(j -> j.subject(user.toString())
                        .claim("email", user + "@example.com").audience(List.of("authenticated"))))
                .contentType(MediaType.APPLICATION_JSON).content(json));
    }

    long createLesson() throws Exception {
        String body = as(userId, "/api/articles/" + articleId + "/lesson", "")
                .andExpect(status().isCreated()).andReturn().getResponse().getContentAsString();
        return ((Number) JsonPath.read(body, "$.id")).longValue();
    }

    static void isProblem(ResultActions result, int status) throws Exception {
        result.andExpect(status().is(status))
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_PROBLEM_JSON));
    }

    @Test
    void generatesOnceThenReturnsTheExistingLesson() throws Exception {
        long id = createLesson();

        as(userId, "/api/articles/" + articleId + "/lesson", "")
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.id").value(id))
                .andExpect(jsonPath("$.articleId").value(articleId))
                .andExpect(jsonPath("$.targetLanguage").value("de"))
                .andExpect(jsonPath("$.cefrLevel").value("B1"))
                .andExpect(jsonPath("$.model").value("nvidia/nemotron-3.5-lightning-30b-a3b"))
                .andExpect(jsonPath("$.vocabulary.length()").value(5))
                .andExpect(jsonPath("$.vocabulary[1].sentenceFromArticle").value("Viele Kunden sind verärgert."))
                .andExpect(jsonPath("$.grammar.pattern").value("Modal verb + infinitive"))
                .andExpect(jsonPath("$.questions.length()").value(5))
                .andExpect(jsonPath("$.questions[0].options.length()").value(4))
                .andExpect(jsonPath("$.questions[0].questionTranslation").value("What is the railway raising?"))
                .andExpect(jsonPath("$.fillInBlank[0].sentenceWithBlank").value("Viele ___ sind verärgert."));

        assertThat(modelCalls).hasValue(1);
        assertThat(jdbc.queryForObject("SELECT payload->'questions'->1->>'correctIndex' FROM lessons WHERE id = ?",
                String.class, id)).isEqualTo("1");
    }

    @Test
    void theLessonDoesNotRevealAnswers() throws Exception {
        as(userId, "/api/articles/" + articleId + "/lesson", "")
                .andExpect(content().string(not(containsString("correctIndex"))))
                .andExpect(content().string(not(containsString("\"answer\""))))
                .andExpect(content().string(not(containsString("explanation\":\"Im ersten Satz"))));
    }

    @Test
    void eachLearnerGetsTheirOwnLessonGeneratedOnceThroughTheCache() throws Exception {
        createLesson();
        as(UUID.randomUUID(), "/api/articles/" + articleId + "/lesson", "").andExpect(status().isCreated());
        // same article, level, explanation language and words: the second learner's lesson comes from llm_cache
        assertThat(modelCalls).hasValue(1);
        assertThat(jdbc.queryForObject("SELECT count(*) FROM lessons", Integer.class)).isEqualTo(2);
        isProblem(as(userId, "/api/articles/999999/lesson", ""), 404);
    }

    @Test
    void attemptIsGradedSavedAndExplained() throws Exception {
        long id = createLesson();

        as(userId, "/api/lessons/" + id + "/attempt", """
                {"answers":{"questions":[0,0,2,3,null],"fillInBlank":["kunden","billiger"]}}""")
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.lessonId").value(id))
                .andExpect(jsonPath("$.correct").value(4))
                .andExpect(jsonPath("$.total").value(7))
                .andExpect(jsonPath("$.questions[1].correct").value(false))
                .andExpect(jsonPath("$.questions[1].correctIndex").value(1))
                .andExpect(jsonPath("$.questions[1].explanation").isNotEmpty())
                .andExpect(jsonPath("$.questions[4].chosenIndex").doesNotExist())
                .andExpect(jsonPath("$.fillInBlank[0].correct").value(true))
                .andExpect(jsonPath("$.fillInBlank[1].answer").value("günstiger"));
        as(userId, "/api/lessons/" + id + "/attempt", ALL_CORRECT).andExpect(jsonPath("$.score").value(1.0));

        assertThat(jdbc.queryForList("SELECT round(score::numeric, 3) FROM lesson_attempts WHERE lesson_id = ? "
                + "ORDER BY id", java.math.BigDecimal.class, id)).extracting(java.math.BigDecimal::doubleValue)
                .containsExactly(0.571, 1.0);
        assertThat(jdbc.queryForObject("SELECT answers->'fillInBlank'->>1 FROM lesson_attempts ORDER BY id LIMIT 1",
                String.class)).isEqualTo("billiger");
        assertThat(modelCalls).hasValue(1); // grading never calls the model
    }

    @Test
    void invalidAttemptsAreRejected() throws Exception {
        long id = createLesson();
        isProblem(as(userId, "/api/lessons/" + id + "/attempt",
                "{\"answers\":{\"questions\":[0,1],\"fillInBlank\":[\"a\",\"b\"]}}"), 400);
        isProblem(as(userId, "/api/lessons/" + id + "/attempt", "{}"), 400);
        isProblem(as(UUID.randomUUID(), "/api/lessons/" + id + "/attempt", ALL_CORRECT), 404);
        isProblem(as(userId, "/api/lessons/999999/attempt", ALL_CORRECT), 404);
        assertThat(jdbc.queryForObject("SELECT count(*) FROM lesson_attempts", Integer.class)).isZero();
    }

    @Test
    void checkGivesInstantFeedbackWithoutStoringAnAttempt() throws Exception {
        long id = createLesson(); // correct indexes 0,1,2,3,0

        as(userId, "/api/lessons/" + id + "/questions/1/check", "{\"chosenIndex\":1}")
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.correct").value(true))
                .andExpect(jsonPath("$.correctIndex").value(1))
                .andExpect(jsonPath("$.explanation").value("The first sentence says the railway is raising prices."))
                .andExpect(jsonPath("$.evidence").value("Die Bahn erhöht im Januar die Preise."));
        as(userId, "/api/lessons/" + id + "/questions/2/check", "{\"chosenIndex\":0}")
                .andExpect(jsonPath("$.correct").value(false))
                .andExpect(jsonPath("$.chosenIndex").value(0))
                .andExpect(jsonPath("$.correctIndex").value(2));

        isProblem(as(userId, "/api/lessons/" + id + "/questions/5/check", "{\"chosenIndex\":0}"), 404);
        isProblem(as(userId, "/api/lessons/" + id + "/questions/0/check", "{\"chosenIndex\":4}"), 400);
        isProblem(as(UUID.randomUUID(), "/api/lessons/" + id + "/questions/0/check", "{\"chosenIndex\":0}"), 404);
        assertThat(jdbc.queryForObject("SELECT count(*) FROM lesson_attempts", Integer.class)).isZero();
    }

    @Test
    void aVocabularyCardIsSavedWithItsSentenceAndMeaning() throws Exception {
        long id = createLesson(); // card 1: Kunde, "Viele Kunden sind verärgert.", "customer"

        as(userId, "/api/lessons/" + id + "/vocabulary/1", "")
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.lemma").value("kunde"))
                .andExpect(jsonPath("$.surfaceForm").value("Kunden"))
                .andExpect(jsonPath("$.sentence").value("Viele Kunden sind verärgert."))
                .andExpect(jsonPath("$.meaningText").value("customer"))
                .andExpect(jsonPath("$.due").value(true));
        assertThat(jdbc.queryForObject("SELECT meaning_model FROM vocabulary_progress", String.class))
                .isEqualTo("nvidia/nemotron-3.5-lightning-30b-a3b");

        isProblem(as(userId, "/api/lessons/" + id + "/vocabulary/1", ""), 409);
        isProblem(as(userId, "/api/lessons/" + id + "/vocabulary/0", ""), 422); // "erhöhen": no vocabulary item
        isProblem(as(userId, "/api/lessons/" + id + "/vocabulary/9", ""), 404);
        isProblem(as(UUID.randomUUID(), "/api/lessons/" + id + "/vocabulary/1", ""), 404);
    }

    @Test
    void modelThatNeverProducesAUsableLessonGives502() throws Exception {
        when(chatClient.prompt().user(any(Consumer.class)).call().entity(Lesson.class))
                .thenReturn(new Lesson(List.of(), null, List.of(), List.of()));
        isProblem(as(userId, "/api/articles/" + articleId + "/lesson", ""), 502);
        assertThat(jdbc.queryForObject("SELECT count(*) FROM lessons", Integer.class)).isZero();
    }
}
