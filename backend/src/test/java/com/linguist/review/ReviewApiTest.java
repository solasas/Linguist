package com.linguist.review;

import static com.linguist.ai.LessonFixtures.ARTICLE;
import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.when;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.jwt;
import static org.springframework.security.test.web.servlet.setup.SecurityMockMvcConfigurers.springSecurity;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.multipart;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.header;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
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
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.mock.web.MockMultipartFile;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.request.AbstractMockHttpServletRequestBuilder;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.web.context.WebApplicationContext;

import com.linguist.TestData;
import com.linguist.TestcontainersConfiguration;
import com.linguist.ai.LessonDtos.Lesson;
import com.linguist.ai.LessonFixtures;
import com.linguist.ai.ReaderAiDtos.KeyWord;
import com.linguist.ai.ReaderAiDtos.SentenceExplanation;

/** The admin review export/import through security, the real database and a mocked model. */
@SpringBootTest
@ActiveProfiles("test")
@Import(TestcontainersConfiguration.class)
class ReviewApiTest {

    @Autowired WebApplicationContext context;
    @Autowired JdbcTemplate jdbc;
    @MockitoBean(answers = Answers.RETURNS_DEEP_STUBS) ChatClient chatClient;
    @MockitoBean EmbeddingModel embeddingModel;

    MockMvc mvc;
    ChatClient.CallResponseSpec call;

    @BeforeEach
    @SuppressWarnings("unchecked")
    void setUp() {
        mvc = MockMvcBuilders.webAppContextSetup(context).addFilters(context.getBean(com.linguist.config.RequestIdFilter.class))
                .apply(springSecurity()).build();
        jdbc.execute("TRUNCATE users, content_items, llm_cache, vector_store RESTART IDENTITY CASCADE");
        jdbc.update("DELETE FROM sources WHERE name = 'Test'");
        long source = TestData.source(jdbc, "de");
        TestData.article(jdbc, source, "de", "Bahn wird teurer", "B1", "READY", "1 hour", ARTICLE);
        TestData.article(jdbc, source, "de", "Zweiter Artikel", "B2", "READY", "2 hours", ARTICLE.replace("Bahn", "Post"));
        TestData.article(jdbc, source, "de", "Noch nicht fertig", "B1", "ENRICHED", "1 hour", ARTICLE);
        when(embeddingModel.embed(anyString())).thenReturn(TestData.filled(0.01f));
        call = chatClient.prompt().user(any(Consumer.class)).call();
        when(call.entity(SentenceExplanation.class)).thenReturn(new SentenceExplanation("The railway raises prices.",
                "Main clause.", List.of(new KeyWord("erhöht", "erhöhen", "raises", null)), null));
        when(call.entity(Lesson.class)).thenReturn(LessonFixtures.valid());
    }

    <B extends AbstractMockHttpServletRequestBuilder<B>> B as(B request, boolean admin) {
        UUID id = UUID.randomUUID();
        return request.with(jwt().jwt(j -> j.subject(id.toString()).claim("email", id + "@example.com")
                .audience(List.of("authenticated")))
                .authorities(admin ? List.of(new SimpleGrantedAuthority("ROLE_ADMIN")) : List.of()));
    }

    List<List<String>> export(String query) throws Exception {
        byte[] body = mvc.perform(as(get("/api/admin/review-export" + query), true))
                .andExpect(status().isOk())
                .andExpect(header().string("Content-Disposition", org.hamcrest.Matchers.containsString("review.csv")))
                .andReturn().getResponse().getContentAsByteArray();
        return Csv.read(new String(body, StandardCharsets.UTF_8));
    }

    @Test
    void exportsThreeExplanationsAndOneLessonPerReadyArticle() throws Exception {
        List<List<String>> rows = export("?count=10");

        assertThat(rows.getFirst()).isEqualTo(ReviewDtos.COLUMNS);
        List<List<String>> data = rows.subList(1, rows.size());
        assertThat(data).hasSize(8); // 2 READY articles x (3 + 1)
        assertThat(data).extracting(r -> r.get(1)).containsExactly(
                "explain_sentence", "explain_sentence", "explain_sentence", "lesson",
                "explain_sentence", "explain_sentence", "explain_sentence", "lesson");
        assertThat(data.getFirst().get(2)).startsWith("Bahn wird teurer (#1, B1)");
        assertThat(data.getFirst().get(4)).contains("Translation: The railway raises prices.");
        assertThat(data.get(3).get(4)).contains("VOCABULARY", "[x] Die Preise", "FILL IN THE BLANK", "→ Kunden");
        assertThat(data).allSatisfy(r -> {
            assertThat(r.get(5)).isEmpty();
            assertThat(r.get(6)).isEmpty();
        });
        assertThat(jdbc.queryForObject("SELECT count(*) FROM lessons", Integer.class)).isZero(); // not stored
    }

    @Test
    void aFailedItemIsMarkedInsteadOfFailingTheExport() throws Exception {
        when(call.entity(Lesson.class)).thenThrow(new IllegalStateException("model said nonsense"));
        List<List<String>> rows = export("?count=1");
        assertThat(rows).hasSize(5);
        assertThat(rows.get(4).get(4)).startsWith("GENERATION FAILED");
    }

    @Test
    void importReportsErrorRates() throws Exception {
        List<List<String>> rows = new ArrayList<>(export("?count=1"));
        rows.set(1, List.of("1", "explain_sentence", "a", "b", "c", "yes", ""));
        rows.set(2, List.of("2", "explain_sentence", "a", "b", "c", "no", "Wrong key word"));
        rows.set(4, List.of("4", "lesson", "a", "b", "c", "no", "wrong key word."));
        MockMultipartFile file = new MockMultipartFile("file", "review.csv", "text/csv",
                Csv.write(rows).getBytes(StandardCharsets.UTF_8));

        mvc.perform(as(multipart("/api/admin/review-import").file(file), true))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.rows").value(4))
                .andExpect(jsonPath("$.reviewed").value(3))
                .andExpect(jsonPath("$.unreviewed").value(1))
                .andExpect(jsonPath("$.operations[0].operation").value("explain_sentence"))
                .andExpect(jsonPath("$.operations[0].errorRate").value(0.5))
                .andExpect(jsonPath("$.operations[1].errorRate").value(1.0))
                .andExpect(jsonPath("$.commonNotes[0].count").value(2));
    }

    @Test
    void onlyAdminsMayUseIt() throws Exception {
        mvc.perform(as(get("/api/admin/review-export"), false)).andExpect(status().isForbidden())
                .andExpect(jsonPath("$.requestId").isNotEmpty());
        mvc.perform(get("/api/admin/review-export")).andExpect(status().isUnauthorized());
        MockMultipartFile file = new MockMultipartFile("file", "review.csv", "text/csv", "id".getBytes());
        mvc.perform(as(multipart("/api/admin/review-import").file(file), false)).andExpect(status().isForbidden());
        mvc.perform(as(get("/api/admin/review-export?count=50"), true)).andExpect(status().isBadRequest());
        mvc.perform(as(get("/api/admin/review-export?lang=fr"), true)).andExpect(status().isBadRequest());
    }
}
