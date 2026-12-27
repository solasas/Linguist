package com.linguist.profile;

import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.containsString;
import static org.hamcrest.Matchers.nullValue;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.when;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.jwt;
import static org.springframework.security.test.web.servlet.setup.SecurityMockMvcConfigurers.springSecurity;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.patch;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.header;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import java.util.Arrays;
import java.util.List;
import java.util.UUID;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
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
import com.linguist.TestcontainersConfiguration;

/** /api/me end to end: real security filter chain (jwt() post-processor), real database, mocked EmbeddingModel. */
@SpringBootTest
@ActiveProfiles("test")
@Import(TestcontainersConfiguration.class)
class MeApiTest {

    static final String PROFILE = """
            {"explanationLanguage":"en","interests":["Sport"," sport ","Climate  Change"],"dailyGoalMinutes":15}
            """;

    @Autowired WebApplicationContext context;
    @Autowired JdbcTemplate jdbc;
    @MockitoBean EmbeddingModel embeddingModel;

    MockMvc mvc;
    UUID userId;

    @BeforeEach
    void setUp() {
        mvc = MockMvcBuilders.webAppContextSetup(context).apply(springSecurity()).build();
        jdbc.execute("TRUNCATE users CASCADE");
        userId = UUID.randomUUID();
        float[] vector = new float[1024];
        Arrays.fill(vector, 0.01f);
        when(embeddingModel.embed(anyString())).thenReturn(vector);
    }

    MockHttpServletRequestBuilder as(UUID id, String email, MockHttpServletRequestBuilder request) {
        return request.with(jwt().jwt(j -> {
            j.subject(id.toString()).audience(List.of("authenticated"));
            if (email != null) j.claim("email", email);
        }));
    }

    MockHttpServletRequestBuilder asUser(MockHttpServletRequestBuilder request) {
        return as(userId, "learner@example.com", request);
    }

    ResultActions send(MockHttpServletRequestBuilder request, String json) throws Exception {
        return mvc.perform(asUser(request).contentType(MediaType.APPLICATION_JSON).content(json));
    }

    long addLanguage(String tag, String level) throws Exception {
        String body = send(post("/api/me/languages"),
                "{\"targetLanguage\":\"" + tag + "\",\"cefrLevel\":\"" + level + "\"}")
                .andExpect(status().isCreated()).andReturn().getResponse().getContentAsString();
        return ((Number) JsonPath.read(body, "$.id")).longValue();
    }

    static void isProblem(ResultActions result, int status) throws Exception {
        result.andExpect(status().is(status))
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_PROBLEM_JSON))
                .andExpect(jsonPath("$.status").value(status));
    }

    // ------------------------------------------------------------------ security and users row

    @Test
    void requestsWithoutTokenGet401Problem() throws Exception {
        isProblem(mvc.perform(get("/api/me")), 401);
        isProblem(mvc.perform(put("/api/me/profile").contentType(MediaType.APPLICATION_JSON).content(PROFILE)), 401);
        assertThat(jdbc.queryForObject("SELECT count(*) FROM users", Integer.class)).isZero();
    }

    @Test
    void healthAndOpenApiDocsArePublic() throws Exception {
        mvc.perform(get("/api/health")).andExpect(status().isOk()).andExpect(jsonPath("$.database").value("UP"));
        mvc.perform(get("/v3/api-docs")).andExpect(status().isOk())
                .andExpect(content().string(containsString("/api/me/languages/{id}")));
    }

    @Test
    void firstRequestCreatesTheUserRowOnceAndKeepsTheEmailCurrent() throws Exception {
        mvc.perform(asUser(get("/api/me")))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.user.id").value(userId.toString()))
                .andExpect(jsonPath("$.user.email").value("learner@example.com"))
                .andExpect(jsonPath("$.user.memberSince").isNotEmpty())
                .andExpect(jsonPath("$.profile").value(nullValue()))
                .andExpect(jsonPath("$.languages").isEmpty());
        mvc.perform(asUser(get("/api/me"))).andExpect(status().isOk());
        mvc.perform(as(userId, "new@example.com", get("/api/me")))
                .andExpect(jsonPath("$.user.email").value("new@example.com"));

        assertThat(jdbc.queryForList("SELECT email FROM users WHERE id = ?", String.class, userId))
                .containsExactly("new@example.com");
    }

    @Test
    void tokenWithoutEmailIs400Problem() throws Exception {
        isProblem(mvc.perform(as(userId, null, get("/api/me"))), 400);
    }

    // ------------------------------------------------------------------ profile

    @Test
    void savesProfileWithNormalizedInterestsAndEmbedding() throws Exception {
        send(put("/api/me/profile"), PROFILE)
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.explanationLanguage").value("en"))
                .andExpect(jsonPath("$.interfaceLanguage").value("en"))
                .andExpect(jsonPath("$.interests").value(org.hamcrest.Matchers.contains("sport", "climate change")))
                .andExpect(jsonPath("$.dailyGoalMinutes").value(15))
                .andExpect(jsonPath("$.personalized").value(true));

        send(put("/api/me/profile"), """
                {"explanationLanguage":"te","interfaceLanguage":"en","interests":["sport"],"dailyGoalMinutes":30}
                """).andExpect(status().isOk()).andExpect(jsonPath("$.explanationLanguage").value("te"));

        mvc.perform(asUser(get("/api/me")))
                .andExpect(jsonPath("$.profile.explanationLanguage").value("te"))
                .andExpect(jsonPath("$.profile.dailyGoalMinutes").value(30));
        var row = jdbc.queryForMap(
                "SELECT vector_dims(interest_embedding) AS dims, embedding_model FROM learner_profiles WHERE user_id = ?",
                userId);
        assertThat(row.get("dims")).isEqualTo(1024);
        assertThat(row.get("embedding_model")).isEqualTo("nvidia/nemotron-3.5-embed-1b");
    }

    @Test
    void theDisplayNameIsOptionalTrimmedAndClearable() throws Exception {
        send(put("/api/me/profile"), PROFILE).andExpect(jsonPath("$.displayName").doesNotExist());
        send(put("/api/me/profile"), PROFILE.replace("\"dailyGoalMinutes\":15", "\"dailyGoalMinutes\":15,\"displayName\":\"  Priya  \""))
                .andExpect(status().isOk()).andExpect(jsonPath("$.displayName").value("Priya"));
        mvc.perform(asUser(get("/api/me"))).andExpect(jsonPath("$.profile.displayName").value("Priya"));
        send(put("/api/me/profile"), PROFILE.replace("\"dailyGoalMinutes\":15", "\"dailyGoalMinutes\":15,\"displayName\":\" \""))
                .andExpect(jsonPath("$.displayName").doesNotExist());
        isProblem(send(put("/api/me/profile"),
                PROFILE.replace("\"dailyGoalMinutes\":15", "\"dailyGoalMinutes\":15,\"displayName\":\"" + "x".repeat(41) + "\"")), 400);
    }

    @Test
    void invalidProfilesAre400Problems() throws Exception {
        isProblem(send(put("/api/me/profile"), PROFILE.replace("\"en\"", "\"fr\"")), 400);          // not an explanation language
        isProblem(send(put("/api/me/profile"), PROFILE.replace("\"en\"", "\"English\"")), 400);     // not BCP 47
        isProblem(send(put("/api/me/profile"), PROFILE.replace("15", "200")), 400);                  // goal > 120
        isProblem(send(put("/api/me/profile"),
                "{\"explanationLanguage\":\"en\",\"interests\":[],\"dailyGoalMinutes\":15}"), 400);
        isProblem(send(put("/api/me/profile"), "{\"explanationLanguage\":\"en\",\"interests\":[\"x\"]}"), 400);
        isProblem(send(put("/api/me/profile"), "not json"), 400);
        assertThat(jdbc.queryForObject("SELECT count(*) FROM learner_profiles", Integer.class)).isZero();
    }

    // ------------------------------------------------------------------ target languages

    @Test
    void theLanguageSelectedLastIsListedFirst() throws Exception {
        long de = addLanguage("de", "A2");
        long fr = addLanguage("fr", "B1");

        mvc.perform(asUser(post("/api/me/languages/" + fr + "/select")))
                .andExpect(status().isOk()).andExpect(jsonPath("$.targetLanguage").value("fr"));
        mvc.perform(asUser(get("/api/me"))).andExpect(jsonPath("$.languages[0].targetLanguage").value("fr"));

        mvc.perform(asUser(post("/api/me/languages/" + de + "/select"))).andExpect(status().isOk());
        mvc.perform(asUser(get("/api/me"))).andExpect(jsonPath("$.languages[0].targetLanguage").value("de"))
                .andExpect(jsonPath("$.languages.length()").value(2));

        isProblem(mvc.perform(asUser(post("/api/me/languages/999999/select"))), 404);
        isProblem(mvc.perform(as(UUID.randomUUID(), "other@example.com", post("/api/me/languages/" + de + "/select"))), 404);
    }

    @Test
    void addsTargetLanguagesAndChangesTheirLevel() throws Exception {
        long de = addLanguage("de", "A2");
        addLanguage("fr", "B1");

        send(patch("/api/me/languages/" + de), "{\"cefrLevel\":\"B2\"}")
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.id").value(de))
                .andExpect(jsonPath("$.targetLanguage").value("de"))
                .andExpect(jsonPath("$.cefrLevel").value("B2"));

        mvc.perform(asUser(get("/api/me")))
                .andExpect(jsonPath("$.languages.length()").value(2))
                .andExpect(jsonPath("$.languages[0].targetLanguage").value("de"))
                .andExpect(jsonPath("$.languages[0].cefrLevel").value("B2"))
                .andExpect(jsonPath("$.languages[1].targetLanguage").value("fr"));
        assertThat(jdbc.queryForObject("SELECT cefr_level FROM learner_languages WHERE id = ?", String.class, de))
                .isEqualTo("B2");
    }

    @Test
    void addLanguageReturnsLocation() throws Exception {
        send(post("/api/me/languages"), "{\"targetLanguage\":\"de\",\"cefrLevel\":\"A1\"}")
                .andExpect(status().isCreated())
                .andExpect(header().string("Location", containsString("/api/me/languages/")))
                .andExpect(jsonPath("$.addedAt").isNotEmpty());
    }

    @Test
    void addingTheSameLanguageTwiceIs409Problem() throws Exception {
        addLanguage("de", "A2");
        isProblem(send(post("/api/me/languages"), "{\"targetLanguage\":\"de\",\"cefrLevel\":\"B1\"}"), 409);
    }

    @Test
    void invalidLanguagesAndLevelsAre400Problems() throws Exception {
        isProblem(send(post("/api/me/languages"), "{\"targetLanguage\":\"es\",\"cefrLevel\":\"A1\"}"), 400); // unsupported
        isProblem(send(post("/api/me/languages"), "{\"targetLanguage\":\"en\",\"cefrLevel\":\"A1\"}"), 400); // explanation only
        isProblem(send(post("/api/me/languages"), "{\"targetLanguage\":\"German\",\"cefrLevel\":\"A1\"}"), 400);
        isProblem(send(post("/api/me/languages"), "{\"targetLanguage\":\"de\",\"cefrLevel\":\"B3\"}"), 400); // not in the enum
        isProblem(send(post("/api/me/languages"), "{\"targetLanguage\":\"de\"}"), 400);

        long de = addLanguage("de", "A2");
        isProblem(send(patch("/api/me/languages/" + de), "{\"cefrLevel\":\"a2\"}"), 400);
        isProblem(send(patch("/api/me/languages/" + de), "{}"), 400);
        isProblem(send(patch("/api/me/languages/abc"), "{\"cefrLevel\":\"B1\"}"), 400);
    }

    @Test
    void cannotChangeAnotherLearnersLanguage() throws Exception {
        long de = addLanguage("de", "A2");
        UUID other = UUID.randomUUID();

        isProblem(mvc.perform(as(other, "other@example.com", patch("/api/me/languages/" + de))
                .contentType(MediaType.APPLICATION_JSON).content("{\"cefrLevel\":\"C2\"}")), 404);
        isProblem(send(patch("/api/me/languages/999999"), "{\"cefrLevel\":\"B1\"}"), 404);
        assertThat(jdbc.queryForObject("SELECT cefr_level FROM learner_languages WHERE id = ?", String.class, de))
                .isEqualTo("A2");
    }

    // ------------------------------------------------------------------ options

    @Test
    void optionsListTheConfiguredSupportedLanguages() throws Exception {
        mvc.perform(asUser(get("/api/me/options")))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.explanationLanguages").value(org.hamcrest.Matchers.contains("en", "te")))
                .andExpect(jsonPath("$.interfaceLanguages").value(org.hamcrest.Matchers.contains("en", "te")))
                .andExpect(jsonPath("$.targetLanguages").value(org.hamcrest.Matchers.contains("fr", "de", "hi")))
                .andExpect(jsonPath("$.cefrLevels").value(org.hamcrest.Matchers.contains("A1", "A2", "B1", "B2", "C1", "C2")))
                .andExpect(jsonPath("$.minDailyGoalMinutes").value(5))
                .andExpect(jsonPath("$.maxDailyGoalMinutes").value(120));
    }

    @Test
    void oldProfileEndpointIsGone() throws Exception {
        isProblem(mvc.perform(asUser(get("/api/profile"))), 404);
    }
}
