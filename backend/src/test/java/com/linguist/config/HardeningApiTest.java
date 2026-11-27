package com.linguist.config;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.when;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.jwt;
import static org.springframework.security.test.web.servlet.setup.SecurityMockMvcConfigurers.springSecurity;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.header;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import java.util.List;
import java.util.UUID;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.ai.chat.messages.AssistantMessage;
import org.springframework.ai.chat.model.ChatModel;
import org.springframework.ai.chat.model.ChatResponse;
import org.springframework.ai.chat.model.Generation;
import org.springframework.ai.chat.prompt.ChatOptions;
import org.springframework.ai.chat.prompt.Prompt;
import org.springframework.ai.embedding.EmbeddingModel;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.context.annotation.Import;
import org.springframework.http.MediaType;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.request.MockHttpServletRequestBuilder;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.web.context.WebApplicationContext;

import com.linguist.TestData;
import com.linguist.TestcontainersConfiguration;
import com.openai.errors.OpenAIIoException;

/** Request ids, the friendly 503 when the model is down, and Spring AI metrics in /actuator/metrics. */
@SpringBootTest
@ActiveProfiles("test")
@Import(TestcontainersConfiguration.class)
class HardeningApiTest {

    @Autowired WebApplicationContext context;
    @Autowired JdbcTemplate jdbc;
    @MockitoBean ChatModel chatModel;
    @MockitoBean EmbeddingModel embeddingModel;

    MockMvc mvc;
    long article;
    long sentence;
    int modelCalls;

    @BeforeEach
    void setUp() {
        mvc = MockMvcBuilders.webAppContextSetup(context).addFilters(context.getBean(com.linguist.config.RequestIdFilter.class))
                .apply(springSecurity()).build();
        jdbc.execute("TRUNCATE users, content_items, llm_cache RESTART IDENTITY CASCADE");
        jdbc.update("DELETE FROM sources WHERE name = 'Test'");
        article = TestData.article(jdbc, TestData.source(jdbc, "de"), "de", "Bahn", "B1", "READY", "1 hour",
                "Die Bahn erhöht die Preise. Viele Kunden sind verärgert.");
        sentence = jdbc.queryForObject("SELECT min(id) FROM content_sentences", Long.class);
        when(embeddingModel.embed(anyString())).thenReturn(TestData.filled(0.01f));
        when(chatModel.getOptions()).thenReturn(ChatOptions.builder().build());
        modelCalls = 0;
    }

    MockHttpServletRequestBuilder as(MockHttpServletRequestBuilder request, boolean admin) {
        UUID id = UUID.randomUUID();
        return request.with(jwt().jwt(j -> j.subject(id.toString()).claim("email", id + "@example.com")
                .audience(List.of("authenticated")))
                .authorities(admin ? List.of(new SimpleGrantedAuthority("ROLE_ADMIN")) : List.of()));
    }

    @Test
    void everyResponseHasARequestIdThatErrorsRepeat() throws Exception {
        String generated = mvc.perform(get("/api/health")).andExpect(header().exists("X-Request-Id"))
                .andReturn().getResponse().getHeader("X-Request-Id");
        assertThat(generated).matches("[0-9a-f-]{36}");

        mvc.perform(get("/api/health").header("X-Request-Id", "app-1234-abcd"))
                .andExpect(header().string("X-Request-Id", "app-1234-abcd"));
        mvc.perform(get("/api/health").header("X-Request-Id", "bad id\nwith newline"))
                .andExpect(header().string("X-Request-Id", org.hamcrest.Matchers.not("bad id\nwith newline")));

        mvc.perform(as(get("/api/articles/999999"), false).header("X-Request-Id", "req-404-xyz"))
                .andExpect(status().isNotFound()).andExpect(jsonPath("$.requestId").value("req-404-xyz"));
        mvc.perform(get("/api/feed?lang=de").header("X-Request-Id", "req-401-xyz"))
                .andExpect(status().isUnauthorized()).andExpect(jsonPath("$.requestId").value("req-401-xyz"));
        mvc.perform(as(post("/api/articles/" + article + "/explain-sentence"), false)
                        .contentType(MediaType.APPLICATION_JSON).content("{}").header("X-Request-Id", "req-400-xyz"))
                .andExpect(status().isBadRequest()).andExpect(jsonPath("$.requestId").value("req-400-xyz"));
    }

    @Test
    void aModelThatIsDownGivesAFriendly503WithoutExtraRetries() throws Exception {
        when(chatModel.call(any(Prompt.class))).thenAnswer(inv -> {
            modelCalls++;
            throw new OpenAIIoException("Request timed out", new java.net.SocketTimeoutException("Read timed out"));
        });
        mvc.perform(as(post("/api/articles/" + article + "/explain-sentence"), false)
                        .contentType(MediaType.APPLICATION_JSON).content("{\"sentenceId\":" + sentence + "}"))
                .andExpect(status().isServiceUnavailable())
                .andExpect(jsonPath("$.title").value("AI service unavailable"))
                .andExpect(jsonPath("$.detail").value("The AI tutor is not available right now. Please try again in a minute."))
                .andExpect(jsonPath("$.requestId").isNotEmpty());
        assertThat(modelCalls).isEqualTo(1); // the OpenAI client retries; our validation retry does not add more
    }

    @Test
    void springAiObservationsAppearInActuatorMetricsForAdmins() throws Exception {
        when(chatModel.call(any(Prompt.class))).thenReturn(new ChatResponse(List.of(new Generation(new AssistantMessage(
                "{\"translation\":\"t\",\"explanation\":\"e\",\"keyWords\":[],\"grammarNote\":null}")))));
        mvc.perform(as(post("/api/articles/" + article + "/explain-sentence"), false)
                        .contentType(MediaType.APPLICATION_JSON).content("{\"sentenceId\":" + sentence + "}"))
                .andExpect(status().isOk());

        mvc.perform(as(get("/actuator/metrics"), true))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.names").value(org.hamcrest.Matchers.hasItems("spring.ai.chat.client",
                        "spring.ai.advisor")));
        mvc.perform(as(get("/actuator/metrics/spring.ai.chat.client"), true)).andExpect(status().isOk());
        mvc.perform(as(get("/actuator/metrics"), false)).andExpect(status().isForbidden());
    }
}
