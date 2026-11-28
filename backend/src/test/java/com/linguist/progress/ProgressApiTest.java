package com.linguist.progress;

import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.closeTo;
import static org.hamcrest.Matchers.contains;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.jwt;
import static org.springframework.security.test.web.servlet.setup.SecurityMockMvcConfigurers.springSecurity;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import java.time.Instant;
import java.time.LocalDate;
import java.time.ZoneOffset;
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
import org.springframework.test.web.servlet.request.MockHttpServletRequestBuilder;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.web.context.WebApplicationContext;

import com.jayway.jsonpath.JsonPath;
import com.linguist.TestData;
import com.linguist.TestcontainersConfiguration;

/** GET /api/progress and /api/sessions against the real database; all figures come from SQL. */
@SpringBootTest
@ActiveProfiles("test")
@Import(TestcontainersConfiguration.class)
class ProgressApiTest {

    @Autowired WebApplicationContext context;
    @Autowired JdbcTemplate jdbc;
    @MockitoBean(answers = Answers.RETURNS_DEEP_STUBS) ChatClient chatClient;
    @MockitoBean EmbeddingModel embeddingModel;

    MockMvc mvc;
    UUID userId = UUID.randomUUID();
    long source;

    @BeforeEach
    void setUp() {
        mvc = MockMvcBuilders.webAppContextSetup(context).apply(springSecurity()).build();
        jdbc.execute("TRUNCATE users, content_items, vocabulary_items RESTART IDENTITY CASCADE");
        jdbc.update("DELETE FROM sources WHERE name = 'Test'");
        source = TestData.source(jdbc, "de");
        jdbc.update("INSERT INTO users (id, email) VALUES (?, ?)", userId, userId + "@example.com");
        jdbc.update("INSERT INTO learner_profiles (user_id, explanation_lang, interface_lang, interests, daily_goal_minutes) "
                + "VALUES (?, 'en', 'en', '{travel}', 15)", userId);
        jdbc.update("INSERT INTO learner_languages (user_id, target_lang, cefr_level) VALUES (?, 'de', 'B1')", userId);
    }

    MockHttpServletRequestBuilder as(UUID user, MockHttpServletRequestBuilder request) {
        return request.with(jwt().jwt(j -> j.subject(user.toString()).claim("email", user + "@example.com")
                .audience(List.of("authenticated"))));
    }

    ResultActions progress(String query) throws Exception {
        return mvc.perform(as(userId, get("/api/progress" + query)));
    }

    static void isProblem(ResultActions result, int status) throws Exception {
        result.andExpect(status().is(status))
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_PROBLEM_JSON));
    }

    /** A finished session of `minutes` that ended `endedAgo` ago (Postgres interval, e.g. '2 days'). */
    void session(String endedAgo, int minutes) {
        jdbc.update("INSERT INTO learning_sessions (user_id, kind, started_at, ended_at) VALUES "
                + "(?, 'READING', now() - CAST(? AS interval) - make_interval(mins => ?), now() - CAST(? AS interval))",
                userId, endedAgo, minutes, endedAgo);
    }

    long article(String lang, String title) {
        long src = lang.equals("de") ? source : TestData.source(jdbc, lang);
        return TestData.article(jdbc, src, lang, title, "B1", "READY", "1 day", "Ein Satz.");
    }

    void view(long article, String ago) {
        jdbc.update("INSERT INTO article_views (user_id, content_item_id, opened_at) VALUES (?, ?, now() - CAST(? AS interval))",
                userId, article, ago);
    }

    void word(String lemma, String lang, int intervalDays, String dueIn) {
        long item = jdbc.queryForObject("INSERT INTO vocabulary_items (lang, lemma, pos) VALUES (?, ?, 'NOUN') RETURNING id",
                Long.class, lang, lemma);
        jdbc.update("INSERT INTO vocabulary_progress (user_id, vocabulary_item_id, interval_days, due_at) "
                + "VALUES (?, ?, ?, now() + CAST(? AS interval))", userId, item, intervalDays, dueIn);
    }

    void mistake(String category, String ago) {
        jdbc.update("INSERT INTO learner_mistakes (user_id, lang, category, original, corrected, explanation, model, created_at) "
                + "VALUES (?, 'de', ?, 'a', 'b', 'c', 'm', now() - CAST(? AS interval))", userId, category, ago);
    }

    @Test
    void streakAndTodaysMinutes() throws Exception {
        session("10 minutes", 20);   // today
        session("1 day", 5);         // yesterday
        session("2 days", 5);        // the day before
        session("4 days", 5);        // gap on day 3 ends the streak
        jdbc.update("INSERT INTO learning_sessions (user_id, kind, started_at) VALUES (?, 'CHAT', now() - interval '3 hours')",
                userId); // never ended: counts for at most 60 minutes

        progress("?lang=de")
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.streakDays").value(3))
                .andExpect(jsonPath("$.activeToday").value(true))
                .andExpect(jsonPath("$.todayMinutes").value(80))
                .andExpect(jsonPath("$.dailyGoalMinutes").value(15))
                .andExpect(jsonPath("$.cefrLevel").value("B1"))
                .andExpect(jsonPath("$.cefrLevelSource").value("SELF_REPORTED"));
    }

    @Test
    void anyActivityCountsTowardsTheStreak() throws Exception {
        view(article("de", "Gestern"), "1 day");
        word("haus", "de", 1, "1 day");
        jdbc.update("UPDATE vocabulary_progress SET last_reviewed_at = now() - interval '2 days' WHERE user_id = ?", userId);
        progress("?lang=de")
                .andExpect(jsonPath("$.streakDays").value(2)) // yesterday + the day before, today still open
                .andExpect(jsonPath("$.activeToday").value(false))
                .andExpect(jsonPath("$.todayMinutes").value(0));
    }

    @Test
    void wordsLessonsAndWeakAreasForTheLanguage() throws Exception {
        word("haus", "de", 30, "5 days");    // mastered
        word("baum", "de", 21, "-1 hour");   // mastered and due
        word("auto", "de", 1, "-1 day");     // due
        word("maison", "fr", 30, "-1 day");  // other language
        long a = article("de", "Lektion");
        long lesson = jdbc.queryForObject("INSERT INTO lessons (user_id, content_item_id, target_lang, cefr_level, payload, model) "
                + "VALUES (?, ?, 'de', 'B1', '{}', 'm') RETURNING id", Long.class, userId, a);
        for (String[] attempt : new String[][] {{"0.5", "1 day"}, {"1.0", "2 days"}, {"0.0", "9 days"}}) {
            jdbc.update("INSERT INTO lesson_attempts (lesson_id, user_id, answers, score, completed_at) "
                    + "VALUES (?, ?, '{}', CAST(? AS real), now() - CAST(? AS interval))", lesson, userId, attempt[0], attempt[1]);
        }
        mistake("GENDER", "1 day");
        mistake("GENDER", "2 days");
        mistake("CONJUGATION", "1 day");
        mistake("CONJUGATION", "3 days");
        mistake("CONJUGATION", "4 days");
        mistake("SPELLING", "1 day");
        mistake("WORD_ORDER", "20 days"); // too old
        mistake("PREPOSITION", "1 hour");
        mistake("PREPOSITION", "2 hours");

        progress("?lang=de")
                .andExpect(jsonPath("$.wordsSaved").value(3))
                .andExpect(jsonPath("$.wordsMastered").value(2))
                .andExpect(jsonPath("$.wordsDue").value(2))
                .andExpect(jsonPath("$.lessonsCompleted").value(1))
                .andExpect(jsonPath("$.averageLessonScore").value(closeTo(0.75, 1e-6)))
                .andExpect(jsonPath("$.weakAreas[*].category").value(contains("CONJUGATION", "GENDER", "PREPOSITION")))
                .andExpect(jsonPath("$.weakAreas[0].count").value(3));
        progress("?lang=fr")
                .andExpect(jsonPath("$.wordsSaved").value(1))
                .andExpect(jsonPath("$.lessonsCompleted").value(0))
                .andExpect(jsonPath("$.averageLessonScore").doesNotExist())
                .andExpect(jsonPath("$.weakAreas.length()").value(0))
                .andExpect(jsonPath("$.cefrLevel").doesNotExist());
    }

    @Test
    void articlesPerDayCoversFourteenLocalDaysWithZeros() throws Exception {
        view(article("de", "Heute 1"), "1 minute");
        view(article("de", "Heute 2"), "2 minutes");
        view(article("de", "Vor drei Tagen"), "3 days");
        view(article("de", "Zu alt"), "20 days");
        view(article("fr", "Français"), "1 minute");

        String body = progress("?lang=de").andExpect(jsonPath("$.articlesPerDay.length()").value(14))
                .andReturn().getResponse().getContentAsString();
        LocalDate today = LocalDate.ofInstant(Instant.now(), ZoneOffset.UTC);
        assertThat((String) JsonPath.read(body, "$.articlesPerDay[13].date")).isEqualTo(today.toString());
        assertThat((String) JsonPath.read(body, "$.articlesPerDay[0].date")).isEqualTo(today.minusDays(13).toString());
        assertThat((Integer) JsonPath.read(body, "$.articlesPerDay[13].count")).isEqualTo(2);
        assertThat((Integer) JsonPath.read(body, "$.articlesPerDay[10].count")).isEqualTo(1);
        assertThat(((List<Integer>) JsonPath.read(body, "$.articlesPerDay[*].count")).stream().mapToInt(i -> i).sum()).isEqualTo(3);
    }

    @Test
    void theWeekShowsMinutesAndActivityForTheLastSevenDays() throws Exception {
        session("10 minutes", 12);
        jdbc.update("INSERT INTO learning_sessions (user_id, kind, started_at, ended_at) VALUES "
                + "(?, 'REVIEW', now() - interval '2 days', now() - interval '2 days' + interval '5 minutes')", userId);
        view(article("de", "Vor vier Tagen"), "4 days");

        String body = progress("?lang=de").andExpect(jsonPath("$.week.length()").value(7))
                .andReturn().getResponse().getContentAsString();
        LocalDate today = LocalDate.ofInstant(Instant.now(), ZoneOffset.UTC);
        assertThat((String) JsonPath.read(body, "$.week[6].date")).isEqualTo(today.toString());
        assertThat((Integer) JsonPath.read(body, "$.week[6].minutes")).isEqualTo(12);
        assertThat((Integer) JsonPath.read(body, "$.week[4].minutes")).isEqualTo(5);
        assertThat((Boolean) JsonPath.read(body, "$.week[2].active")).isTrue(); // read an article, no session
        assertThat((Integer) JsonPath.read(body, "$.week[2].minutes")).isZero();
        assertThat((Boolean) JsonPath.read(body, "$.week[5].active")).isFalse();
    }

    @Test
    void localDaysFollowTheAppsUtcOffset() throws Exception {
        // 23:30 UTC yesterday is already "today" 05:00 in India (+05:30) but still yesterday in UTC.
        jdbc.update("INSERT INTO article_views (user_id, content_item_id, opened_at) VALUES "
                + "(?, ?, date_trunc('day', now() AT TIME ZONE 'UTC') AT TIME ZONE 'UTC' - interval '30 minutes')",
                userId, article("de", "Spät"));
        LocalDate todayUtc = LocalDate.ofInstant(Instant.now(), ZoneOffset.UTC);
        LocalDate todayIndia = LocalDate.ofInstant(Instant.now(), ZoneOffset.ofHoursMinutes(5, 30));
        String utc = progress("?lang=de").andReturn().getResponse().getContentAsString();
        String india = progress("?lang=de&tzOffsetMinutes=330").andReturn().getResponse().getContentAsString();
        assertThat((Integer) JsonPath.read(utc, "$.articlesPerDay[12].count")).isEqualTo(1); // yesterday in UTC
        // India is 0 or 1 day ahead of UTC; the view's local date is todayUtc in India terms
        int indiaIndex = 13 - (int) (todayIndia.toEpochDay() - todayUtc.toEpochDay());
        assertThat((Integer) JsonPath.read(india, "$.articlesPerDay[" + indiaIndex + "].count")).isEqualTo(1);
    }

    @Test
    void sessionsStartAndEndOnceForTheirOwner() throws Exception {
        String started = mvc.perform(as(userId, post("/api/sessions/start")).contentType(MediaType.APPLICATION_JSON)
                        .content("{\"kind\":\"LESSON\"}"))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.kind").value("LESSON"))
                .andExpect(jsonPath("$.endedAt").doesNotExist())
                .andReturn().getResponse().getContentAsString();
        long id = ((Number) JsonPath.read(started, "$.id")).longValue();

        String ended = mvc.perform(as(userId, post("/api/sessions/" + id + "/end")))
                .andExpect(status().isOk()).andExpect(jsonPath("$.endedAt").isNotEmpty())
                .andReturn().getResponse().getContentAsString();
        mvc.perform(as(userId, post("/api/sessions/" + id + "/end")))
                .andExpect(jsonPath("$.endedAt").value((String) JsonPath.read(ended, "$.endedAt"))); // kept

        isProblem(mvc.perform(as(UUID.randomUUID(), post("/api/sessions/" + id + "/end"))), 404);
        isProblem(mvc.perform(as(userId, post("/api/sessions/start")).contentType(MediaType.APPLICATION_JSON)
                .content("{\"kind\":\"NAP\"}")), 400);
        isProblem(mvc.perform(as(userId, post("/api/sessions/start")).contentType(MediaType.APPLICATION_JSON)
                .content("{}")), 400);
        assertThat(jdbc.queryForObject("SELECT count(*) FROM learning_sessions", Integer.class)).isEqualTo(1);
    }

    @Test
    void invalidProgressRequests() throws Exception {
        isProblem(progress("?lang=en"), 400);
        isProblem(progress(""), 400);
        isProblem(progress("?lang=de&tzOffsetMinutes=900"), 400);
        isProblem(mvc.perform(get("/api/progress?lang=de")), 401);
    }
}
