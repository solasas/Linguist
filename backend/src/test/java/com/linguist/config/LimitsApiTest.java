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
import java.util.concurrent.atomic.AtomicInteger;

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
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.context.TestPropertySource;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;
import org.springframework.test.web.servlet.request.MockHttpServletRequestBuilder;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.web.context.WebApplicationContext;

import com.linguist.TestData;
import com.linguist.TestcontainersConfiguration;
import com.linguist.ai.LlmCacheService;

import io.micrometer.core.instrument.MeterRegistry;

/** Per-user rate limit, daily AI budget and the cache counters, with small limits and a scripted model. */
@SpringBootTest
@ActiveProfiles("test")
@Import(TestcontainersConfiguration.class)
@TestPropertySource(properties = {"linguist.limits.requests-per-minute=8", "linguist.limits.ai-calls-per-day=2"})
class LimitsApiTest {

    static final String EXPLANATION = "{\"translation\":\"t\",\"explanation\":\"e\",\"keyWords\":[],\"grammarNote\":null}";
    static final String TUTOR = "{\"translation\":\"In English.\",\"reply\":\"Gut!\",\"followUp\":\"Und?\",\"corrections\":[]}";

    @Autowired WebApplicationContext context;
    @Autowired JdbcTemplate jdbc;
    @Autowired MeterRegistry meters;
    @MockitoBean ChatModel chatModel;
    @MockitoBean EmbeddingModel embeddingModel;

    MockMvc mvc;
    long article;
    List<Long> sentences;
    AtomicInteger modelCalls = new AtomicInteger();

    @BeforeEach
    void setUp() {
        mvc = MockMvcBuilders.webAppContextSetup(context).addFilters(context.getBean(RequestIdFilter.class))
                .apply(springSecurity()).build();
        jdbc.execute("TRUNCATE users, content_items, llm_cache, spring_ai_chat_memory RESTART IDENTITY CASCADE");
        jdbc.update("DELETE FROM sources WHERE name = 'Test'");
        article = TestData.article(jdbc, TestData.source(jdbc, "de"), "de", "Bahn", "B1", "READY", "1 hour",
                "Die Bahn erhöht die Preise. Viele Kunden sind verärgert. Das Ticket wird teurer. Es regnet.");
        sentences = jdbc.queryForList("SELECT id FROM content_sentences ORDER BY position", Long.class);
        when(embeddingModel.embed(anyString())).thenReturn(TestData.filled(0.01f));
        when(chatModel.getOptions()).thenReturn(ChatOptions.builder().build());
        modelCalls.set(0);
        when(chatModel.call(any(Prompt.class))).thenAnswer(inv -> {
            modelCalls.incrementAndGet();
            String text = ((Prompt) inv.getArgument(0)).getContents();
            return new ChatResponse(List.of(new Generation(new AssistantMessage(
                    text.contains("conversation tutor") ? TUTOR : EXPLANATION))));
        });
    }

    MockHttpServletRequestBuilder as(UUID user, MockHttpServletRequestBuilder request) {
        return request.with(jwt().jwt(j -> j.subject(user.toString()).claim("email", user + "@example.com")
                .audience(List.of("authenticated"))));
    }

    ResultActions explain(UUID user, long sentenceId) throws Exception {
        return mvc.perform(as(user, post("/api/articles/" + article + "/explain-sentence"))
                .contentType(MediaType.APPLICATION_JSON).content("{\"sentenceId\":" + sentenceId + "}"));
    }

    double count(String operation, String result) {
        var counter = meters.find(LlmCacheService.CACHE_METRIC).tags("operation", operation, "result", result).counter();
        return counter == null ? 0 : counter.count();
    }

    @Test
    void theDailyAiBudgetCountsModelCallsNotCacheHits() throws Exception {
        UUID user = UUID.randomUUID();
        explain(user, sentences.get(0)).andExpect(status().isOk());
        explain(user, sentences.get(1)).andExpect(status().isOk());
        explain(user, sentences.get(0)).andExpect(status().isOk()); // cached: free

        explain(user, sentences.get(2))
                .andExpect(status().isTooManyRequests())
                .andExpect(header().exists("Retry-After"))
                .andExpect(jsonPath("$.title").value("Daily AI limit reached"))
                .andExpect(jsonPath("$.detail").value(org.hamcrest.Matchers.startsWith("You've used today's 2 AI requests.")))
                .andExpect(jsonPath("$.limit").value(2))
                .andExpect(jsonPath("$.resetsAt").isNotEmpty())
                .andExpect(jsonPath("$.requestId").isNotEmpty());
        assertThat(modelCalls).hasValue(2);
        assertThat(jdbc.queryForObject("SELECT calls FROM ai_usage WHERE user_id = ?", Integer.class, user)).isEqualTo(2);

        // another learner has their own budget, and cached answers stay free for them too
        UUID other = UUID.randomUUID();
        explain(other, sentences.get(1)).andExpect(status().isOk());
        explain(other, sentences.get(3)).andExpect(status().isOk());
        assertThat(jdbc.queryForObject("SELECT calls FROM ai_usage WHERE user_id = ?", Integer.class, other)).isEqualTo(1);
    }

    @Test
    void aTutorMessageOverBudgetIsNotKeptInTheConversation() throws Exception {
        UUID user = UUID.randomUUID();
        jdbc.update("INSERT INTO users (id, email) VALUES (?, ?)", user, user + "@example.com");
        jdbc.update("INSERT INTO learner_languages (user_id, target_lang, cefr_level) VALUES (?, 'de', 'B1')", user);
        String started = mvc.perform(as(user, post("/api/conversations")).contentType(MediaType.APPLICATION_JSON)
                .content("{}")).andExpect(status().isCreated()).andReturn().getResponse().getContentAsString();
        long id = ((Number) com.jayway.jsonpath.JsonPath.read(started, "$.id")).longValue();
        jdbc.update("INSERT INTO ai_usage (user_id, day, calls) VALUES (?, (now() AT TIME ZONE 'UTC')::date, 2)", user);

        mvc.perform(as(user, post("/api/conversations/" + id + "/messages")).contentType(MediaType.APPLICATION_JSON)
                .content("{\"text\":\"Hallo!\"}")).andExpect(status().isTooManyRequests());
        assertThat(modelCalls).hasValue(0);
        assertThat(jdbc.queryForObject("SELECT count(*) FROM spring_ai_chat_memory", Integer.class)).isZero();
        assertThat(jdbc.queryForObject("SELECT count(*) FROM conversation_messages", Integer.class)).isZero();
    }

    @Test
    void cacheHitsAndMissesAreCounted() throws Exception {
        double hits = count("explain_sentence", "hit");
        double misses = count("explain_sentence", "miss");
        UUID user = UUID.randomUUID();
        explain(user, sentences.get(0));
        explain(user, sentences.get(0));
        assertThat(count("explain_sentence", "miss") - misses).isEqualTo(1);
        assertThat(count("explain_sentence", "hit") - hits).isEqualTo(1);
        assertThat(meters.find(LlmCacheService.HIT_RATIO_METRIC).gauge().value()).isBetween(0.0, 1.0);
    }

    @Test
    void sixtyPerMinuteIsEightHereAndPerUser() throws Exception {
        UUID user = UUID.randomUUID();
        for (int i = 0; i < 8; i++) {
            mvc.perform(as(user, get("/api/me"))).andExpect(status().isOk());
        }
        mvc.perform(as(user, get("/api/me")))
                .andExpect(status().isTooManyRequests())
                .andExpect(header().exists("Retry-After"))
                .andExpect(jsonPath("$.title").value("Too many requests"))
                .andExpect(jsonPath("$.retryAfterSeconds").isNumber());
        mvc.perform(as(UUID.randomUUID(), get("/api/me"))).andExpect(status().isOk()); // others unaffected
        for (int i = 0; i < 12; i++) {
            mvc.perform(get("/api/health")).andExpect(status().isOk()); // exempt
        }
    }
}
