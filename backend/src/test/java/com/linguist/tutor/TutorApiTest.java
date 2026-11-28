package com.linguist.tutor;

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

import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.ai.chat.messages.AssistantMessage;
import org.springframework.ai.chat.messages.Message;
import org.springframework.ai.chat.messages.MessageType;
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
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;
import org.springframework.test.web.servlet.request.MockHttpServletRequestBuilder;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.web.context.WebApplicationContext;

import com.jayway.jsonpath.JsonPath;
import com.linguist.TestData;
import com.linguist.TestcontainersConfiguration;

/**
 * /api/conversations through the real ChatClients, MessageChatMemoryAdvisor and JDBC chat memory (on the
 * Flyway-created table); only the ChatModel is scripted.
 */
@SpringBootTest
@ActiveProfiles("test")
@Import(TestcontainersConfiguration.class)
class TutorApiTest {

    static final String SUMMARY = "{\"summary\":\"Rail fares go up in January.\",\"simplifiedVersion\":\"Die Bahn wird teurer.\"}";
    static final String OPENING = "{\"translation\":\"In English.\",\"reply\":\"Hallo! Wir sprechen über die Bahn.\",\"followUp\":\"Fährst du oft Zug?\",\"corrections\":[]}";
    static final String TURN = """
            {"translation":"In English.","reply":"Ah, du bist mit dem Zug gefahren.","followUp":"Wohin?","corrections":[
              {"original":"habe gefahren","corrected":"bin gefahren","explanation":"fahren uses sein.","category":"CONJUGATION"}]}""";
    static final String HINT = "{\"answer\":\"Ja, ich fahre jeden Tag.\",\"translation\":\"Yes, I go every day.\"}";
    static final String SIMPLER = "{\"text\":\"Hallo! Es geht um die Bahn. Fährst du Zug?\",\"translation\":\"Hi! It is about the railway. Do you take the train?\"}";
    static final String CLEAN_TURN = "{\"translation\":\"In English.\",\"reply\":\"Super!\",\"followUp\":\"Und morgen?\",\"corrections\":[]}";

    @Autowired WebApplicationContext context;
    @Autowired JdbcTemplate jdbc;
    @MockitoBean ChatModel chatModel;
    @MockitoBean EmbeddingModel embeddingModel;

    MockMvc mvc;
    UUID userId = UUID.randomUUID();
    long article;
    List<Prompt> prompts;
    String nextTurn;

    @BeforeEach
    void setUp() {
        mvc = MockMvcBuilders.webAppContextSetup(context).apply(springSecurity()).build();
        jdbc.execute("TRUNCATE users, content_items, llm_cache, vector_store, spring_ai_chat_memory RESTART IDENTITY CASCADE");
        jdbc.update("DELETE FROM sources WHERE name = 'Test'");
        article = TestData.article(jdbc, TestData.source(jdbc, "de"), "de", "Bahn wird teurer", "B1", "READY",
                "1 hour", "Die Bahn erhöht die Preise. Viele Kunden sind verärgert.");
        when(embeddingModel.embed(anyString())).thenReturn(TestData.filled(0.01f));
        when(embeddingModel.dimensions()).thenReturn(1024);

        prompts = new ArrayList<>();
        nextTurn = TURN;
        when(chatModel.getOptions()).thenReturn(ChatOptions.builder().build());
        when(chatModel.call(any(Prompt.class))).thenAnswer(inv -> {
            Prompt prompt = inv.getArgument(0);
            prompts.add(prompt);
            String text = prompt.getContents();
            String answer = text.contains("Summarize this") ? SUMMARY
                    : text.contains("Start the conversation") ? OPENING
                    : text.contains("help a learner") ? HINT
                    : text.contains("did not understand") ? SIMPLER : nextTurn;
            return new ChatResponse(List.of(new Generation(new AssistantMessage(answer))));
        });
    }

    void onboard(UUID user) {
        jdbc.update("INSERT INTO users (id, email) VALUES (?, ?) ON CONFLICT DO NOTHING", user, user + "@example.com");
        jdbc.update("INSERT INTO learner_profiles (user_id, explanation_lang, interface_lang, interests, daily_goal_minutes) "
                + "VALUES (?, 'en', 'en', '{travel,science}', 10)", user);
        jdbc.update("INSERT INTO learner_languages (user_id, target_lang, cefr_level) VALUES (?, 'de', 'A2')", user);
    }

    MockHttpServletRequestBuilder as(UUID user, MockHttpServletRequestBuilder request) {
        return request.with(jwt().jwt(j -> j.subject(user.toString()).claim("email", user + "@example.com")
                .audience(List.of("authenticated"))));
    }

    ResultActions postJson(UUID user, String path, String json) throws Exception {
        return mvc.perform(as(user, post(path)).contentType(MediaType.APPLICATION_JSON).content(json));
    }

    long start(String json) throws Exception {
        String body = postJson(userId, "/api/conversations", json).andExpect(status().isCreated())
                .andReturn().getResponse().getContentAsString();
        return ((Number) JsonPath.read(body, "$.id")).longValue();
    }

    static void isProblem(ResultActions result, int status) throws Exception {
        result.andExpect(status().is(status))
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_PROBLEM_JSON));
    }

    List<String> memory(long conversationId) {
        return jdbc.queryForList("SELECT type || ':' || content FROM spring_ai_chat_memory WHERE conversation_id = ? "
                + "ORDER BY sequence_id", String.class, "conversation-" + conversationId);
    }

    @Test
    void anArticleConversationOpensWithAQuestionFromTheSummary() throws Exception {
        onboard(userId);
        postJson(userId, "/api/conversations", "{\"contentItemId\":" + article + "}")
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.articleTitle").value("Bahn wird teurer"))
                .andExpect(jsonPath("$.targetLanguage").value("de"))
                .andExpect(jsonPath("$.cefrLevel").value("A2"))
                .andExpect(jsonPath("$.messages.length()").value(1))
                .andExpect(jsonPath("$.messages[0].role").value("TUTOR"))
                .andExpect(jsonPath("$.messages[0].text").value("Hallo! Wir sprechen über die Bahn."))
                .andExpect(jsonPath("$.messages[0].followUp").value("Fährst du oft Zug?"))
                .andExpect(jsonPath("$.messages[0].translation").value("In English."));

        Prompt opening = prompts.get(1);
        assertThat(opening.getContents()).contains("Rail fares go up in January.", "Bahn wird teurer");
        long id = jdbc.queryForObject("SELECT id FROM conversations", Long.class);
        assertThat(memory(id)).containsExactly("ASSISTANT:Hallo! Wir sprechen über die Bahn.\nFährst du oft Zug?");
    }

    @Test
    void messagesAreCorrectedRememberedAndFeedTheNextPrompt() throws Exception {
        onboard(userId);
        long id = start("{\"contentItemId\":" + article + "}");

        postJson(userId, "/api/conversations/" + id + "/messages", "{\"text\":\" Ich habe gefahren mit dem Zug. \"}")
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.learner.role").value("LEARNER"))
                .andExpect(jsonPath("$.learner.text").value("Ich habe gefahren mit dem Zug."))
                .andExpect(jsonPath("$.learner.corrections[0].original").value("habe gefahren"))
                .andExpect(jsonPath("$.learner.corrections[0].corrected").value("bin gefahren"))
                .andExpect(jsonPath("$.learner.corrections[0].category").value("CONJUGATION"))
                .andExpect(jsonPath("$.tutor.text").value("Ah, du bist mit dem Zug gefahren."))
                .andExpect(jsonPath("$.tutor.followUp").value("Wohin?"));

        assertThat(jdbc.queryForList("SELECT category || '|' || original || '|' || corrected || '|' || model "
                + "FROM learner_mistakes WHERE user_id = ?", String.class, userId))
                .containsExactly("CONJUGATION|habe gefahren|bin gefahren|nvidia/nemotron-3.5-lightning-30b-a3b");

        // The conversation id reaches the memory advisor: opening + this exchange, learner text stored as written.
        List<String> remembered = memory(id);
        assertThat(remembered).hasSize(3);
        assertThat(remembered.get(1)).isEqualTo("USER:Ich habe gefahren mit dem Zug.");
        assertThat(remembered.get(2)).startsWith("ASSISTANT:");

        nextTurn = CLEAN_TURN;
        postJson(userId, "/api/conversations/" + id + "/messages", "{\"text\":\"Nach Berlin.\"}")
                .andExpect(jsonPath("$.learner.corrections.length()").value(0));
        Prompt last = prompts.getLast();
        String system = last.getInstructions().stream().filter(m -> m.getMessageType() == MessageType.SYSTEM)
                .map(Message::getText).findFirst().orElseThrow();
        assertThat(system).contains("German", "A2", "the news article \"Bahn wird teurer\"",
                "- habe gefahren → bin gefahren (CONJUGATION)", "English");
        assertThat(last.getInstructions().stream().filter(m -> m.getMessageType() == MessageType.USER)
                .map(Message::getText).toList()).first().isEqualTo("Ich habe gefahren mit dem Zug.");

        mvc.perform(as(userId, get("/api/conversations/" + id + "/messages")))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.length()").value(5))
                .andExpect(jsonPath("$[*].role").value(org.hamcrest.Matchers.contains(
                        "TUTOR", "LEARNER", "TUTOR", "LEARNER", "TUTOR")))
                .andExpect(jsonPath("$[1].corrections[0].corrected").value("bin gefahren"))
                .andExpect(jsonPath("$[2].corrections").doesNotExist())
                .andExpect(jsonPath("$[4].followUp").value("Und morgen?"));
    }

    @Test
    void aFreeConversationUsesTheLearnersFirstLanguageAndInterests() throws Exception {
        onboard(userId);
        postJson(userId, "/api/conversations", "{}")
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.contentItemId").doesNotExist())
                .andExpect(jsonPath("$.targetLanguage").value("de"))
                .andExpect(jsonPath("$.messages.length()").value(0));
        assertThat(prompts).isEmpty(); // the learner speaks first

        long id = jdbc.queryForObject("SELECT id FROM conversations", Long.class);
        nextTurn = CLEAN_TURN;
        postJson(userId, "/api/conversations/" + id + "/messages", "{\"text\":\"Hallo!\"}").andExpect(status().isOk());
        assertThat(prompts.getFirst().getContents()).contains("Topic of the conversation: travel, science");
    }

    @Test
    void aFocusConversationOpensWithPracticeOnThatMistakeType() throws Exception {
        onboard(userId);
        jdbc.update("INSERT INTO learner_mistakes (user_id, lang, category, original, corrected, explanation, model) "
                + "VALUES (?, 'de', 'CONJUGATION', 'habe gegangen', 'bin gegangen', 'sein', 'm')", userId);
        postJson(userId, "/api/conversations", "{\"focusCategory\":\"CONJUGATION\"}")
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.focusCategory").value("CONJUGATION"))
                .andExpect(jsonPath("$.messages.length()").value(1))
                .andExpect(jsonPath("$.messages[0].role").value("TUTOR"));
        assertThat(prompts.getFirst().getContents()).contains("conjugation (CONJUGATION)", "habe gegangen → bin gegangen");
        assertThat(jdbc.queryForObject("SELECT focus_category FROM conversations", String.class)).isEqualTo("CONJUGATION");

        long id = jdbc.queryForObject("SELECT id FROM conversations", Long.class);
        nextTurn = CLEAN_TURN;
        postJson(userId, "/api/conversations/" + id + "/messages", "{\"text\":\"Ich bin gegangen.\"}")
                .andExpect(status().isOk());
        assertThat(prompts.getLast().getContents()).contains("Practice focus: conjugation (CONJUGATION)");

        isProblem(postJson(userId, "/api/conversations",
                "{\"contentItemId\":" + article + ",\"focusCategory\":\"GENDER\"}"), 400);
        isProblem(postJson(userId, "/api/conversations", "{\"focusCategory\":\"STYLE\"}"), 400);
    }

    @Test
    void helpAndSimplerWorkOnTheTutorsLastMessageWithoutChangingTheConversation() throws Exception {
        onboard(userId);
        long id = start("{\"contentItemId\":" + article + "}");
        int before = jdbc.queryForObject("SELECT count(*) FROM conversation_messages", Integer.class);

        postJson(userId, "/api/conversations/" + id + "/help", "")
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.answer").value("Ja, ich fahre jeden Tag."))
                .andExpect(jsonPath("$.translation").value("Yes, I go every day."));
        assertThat(prompts.getLast().getContents()).contains("Hallo! Wir sprechen über die Bahn.", "Fährst du oft Zug?");

        long tutorMessage = jdbc.queryForObject("SELECT id FROM conversation_messages WHERE role = 'TUTOR'", Long.class);
        postJson(userId, "/api/conversations/" + id + "/simpler", "")
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.messageId").value(tutorMessage))
                .andExpect(jsonPath("$.text").value("Hallo! Es geht um die Bahn. Fährst du Zug?"));

        assertThat(jdbc.queryForObject("SELECT count(*) FROM conversation_messages", Integer.class)).isEqualTo(before);
        isProblem(postJson(UUID.randomUUID(), "/api/conversations/" + id + "/help", ""), 404);

        long free = start("{}"); // the learner speaks first: nothing to help with yet
        isProblem(postJson(userId, "/api/conversations/" + free + "/help", ""), 422);
    }

    @Test
    void invalidRequests() throws Exception {
        isProblem(postJson(userId, "/api/conversations", "{}"), 400); // no target language yet
        onboard(userId);
        long id = start("{\"contentItemId\":" + article + "}");
        isProblem(postJson(userId, "/api/conversations/" + id + "/messages", "{\"text\":\"  \"}"), 400);
        isProblem(postJson(userId, "/api/conversations/" + id + "/messages", "{\"text\":\"" + "a".repeat(1001) + "\"}"), 400);
        isProblem(postJson(userId, "/api/conversations", "{\"contentItemId\":999999}"), 404);

        UUID other = UUID.randomUUID();
        isProblem(postJson(other, "/api/conversations/" + id + "/messages", "{\"text\":\"Hallo\"}"), 404);
        isProblem(mvc.perform(as(other, get("/api/conversations/" + id + "/messages"))), 404);
    }

    @Test
    void aModelThatNeverAnswersValidlyGives502AndStoresNothing() throws Exception {
        onboard(userId);
        long id = start("{\"contentItemId\":" + article + "}");
        nextTurn = "{\"translation\":\"In English.\",\"reply\":\"\",\"corrections\":[]}";

        isProblem(postJson(userId, "/api/conversations/" + id + "/messages", "{\"text\":\"Hallo\"}"), 502);
        assertThat(jdbc.queryForObject("SELECT count(*) FROM conversation_messages", Integer.class)).isEqualTo(1);
        assertThat(memory(id)).hasSize(1); // only the opening
    }
}
