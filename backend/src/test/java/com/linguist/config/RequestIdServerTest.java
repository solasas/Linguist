package com.linguist.config;

import static org.assertj.core.api.Assertions.assertThat;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;

import org.junit.jupiter.api.Test;
import org.springframework.ai.embedding.EmbeddingModel;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.test.web.server.LocalServerPort;
import org.springframework.context.annotation.Import;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.context.bean.override.mockito.MockitoBean;

import com.linguist.TestcontainersConfiguration;

/** The real servlet container registers RequestIdFilter in front of Spring Security. */
@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)
@ActiveProfiles("test")
@Import(TestcontainersConfiguration.class)
class RequestIdServerTest {

    @LocalServerPort int port;
    @MockitoBean EmbeddingModel embeddingModel;

    @Test
    void theRunningServerReturnsRequestIdsAlsoOnAuthErrors() throws Exception {
        HttpClient http = HttpClient.newHttpClient();
        HttpResponse<String> health = http.send(HttpRequest.newBuilder(URI.create("http://localhost:" + port + "/api/health"))
                .build(), HttpResponse.BodyHandlers.ofString());
        assertThat(health.headers().firstValue("X-Request-Id")).isPresent();

        HttpResponse<String> unauthorized = http.send(HttpRequest.newBuilder(
                        URI.create("http://localhost:" + port + "/api/feed?lang=de"))
                .header("X-Request-Id", "server-test-401").build(), HttpResponse.BodyHandlers.ofString());
        assertThat(unauthorized.statusCode()).isEqualTo(401);
        assertThat(unauthorized.headers().firstValue("X-Request-Id")).contains("server-test-401");
        assertThat(unauthorized.body()).contains("\"requestId\":\"server-test-401\"");
    }
}
