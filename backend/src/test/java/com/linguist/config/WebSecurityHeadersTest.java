package com.linguist.config;

import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.jwt;
import static org.springframework.security.test.web.servlet.setup.SecurityMockMvcConfigurers.springSecurity;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.options;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.header;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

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
import org.springframework.test.context.TestPropertySource;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.web.context.WebApplicationContext;

import com.linguist.TestcontainersConfiguration;

/** Security headers, CORS for allowed browser origins only, and POST /api/feedback. */
@SpringBootTest
@ActiveProfiles("test")
@Import(TestcontainersConfiguration.class)
@TestPropertySource(properties = "linguist.cors.allowed-origins=https://app.linguist.example")
class WebSecurityHeadersTest {

    @Autowired WebApplicationContext context;
    @Autowired JdbcTemplate jdbc;
    @MockitoBean EmbeddingModel embeddingModel;

    MockMvc mvc;

    @BeforeEach
    void setUp() {
        mvc = MockMvcBuilders.webAppContextSetup(context).apply(springSecurity()).build();
    }

    @Test
    void securityHeadersOnEveryApiResponse() throws Exception {
        mvc.perform(get("/api/health"))
                .andExpect(header().string("X-Content-Type-Options", "nosniff"))
                .andExpect(header().string("X-Frame-Options", "DENY"))
                .andExpect(header().string("Referrer-Policy", "no-referrer"))
                .andExpect(header().string("Content-Security-Policy", "default-src 'none'; frame-ancestors 'none'"))
                .andExpect(header().string("Permissions-Policy", "camera=(), microphone=(), geolocation=()"));
        mvc.perform(get("/api/health").secure(true))
                .andExpect(header().string("Strict-Transport-Security", "max-age=31536000 ; includeSubDomains"));
    }

    @Test
    void corsAllowsOnlyConfiguredOrigins() throws Exception {
        mvc.perform(options("/api/feed").header("Origin", "https://app.linguist.example")
                        .header("Access-Control-Request-Method", "GET")
                        .header("Access-Control-Request-Headers", "Authorization"))
                .andExpect(status().isOk())
                .andExpect(header().string("Access-Control-Allow-Origin", "https://app.linguist.example"));
        mvc.perform(options("/api/feed").header("Origin", "https://evil.example")
                        .header("Access-Control-Request-Method", "GET"))
                .andExpect(status().isForbidden())
                .andExpect(header().doesNotExist("Access-Control-Allow-Origin"));
    }

    @Test
    void feedbackIsStoredForTheSignedInUser() throws Exception {
        jdbc.execute("TRUNCATE users RESTART IDENTITY CASCADE");
        UUID user = UUID.randomUUID();
        mvc.perform(post("/api/feedback").with(jwt().jwt(j -> j.subject(user.toString())
                        .claim("email", user + "@example.com").audience(List.of("authenticated"))))
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("""
                                {"category":"BUG","message":"  The play button does nothing. ","screen":"reader",
                                 "appVersion":"1.0.0+1","platform":"android"}"""))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.id").isNumber());
        org.assertj.core.api.Assertions.assertThat(jdbc.queryForObject(
                "SELECT category || '|' || message || '|' || screen || '|' || app_version FROM feedback WHERE user_id = ?",
                String.class, user)).isEqualTo("BUG|The play button does nothing.|reader|1.0.0+1");

        for (String bad : List.of("{\"category\":\"BUG\",\"message\":\"  \"}", "{\"category\":\"PRAISE\",\"message\":\"x\"}",
                "{\"category\":\"BUG\",\"message\":\"" + "a".repeat(2001) + "\"}")) {
            mvc.perform(post("/api/feedback").with(jwt().jwt(j -> j.subject(user.toString())
                            .claim("email", user + "@example.com").audience(List.of("authenticated"))))
                    .contentType(MediaType.APPLICATION_JSON).content(bad)).andExpect(status().isBadRequest());
        }
        mvc.perform(post("/api/feedback").contentType(MediaType.APPLICATION_JSON)
                .content("{\"category\":\"BUG\",\"message\":\"x\"}")).andExpect(status().isUnauthorized());
    }
}
