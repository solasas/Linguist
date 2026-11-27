package com.linguist.ai;

import static org.assertj.core.api.Assertions.assertThat;

import java.util.Map;
import java.util.concurrent.atomic.AtomicInteger;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.ai.embedding.EmbeddingModel;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.context.annotation.Import;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.context.bean.override.mockito.MockitoBean;

import com.linguist.TestcontainersConfiguration;
import com.linguist.ai.ReaderAiDtos.ArticleSummary;

@SpringBootTest
@ActiveProfiles("test")
@Import(TestcontainersConfiguration.class)
class LlmCacheServiceTest {

    @Autowired LlmCacheService cache;
    @Autowired JdbcTemplate jdbc;
    @MockitoBean EmbeddingModel embeddingModel;

    @BeforeEach
    void clean() {
        jdbc.execute("TRUNCATE llm_cache");
    }

    @Test
    void computesOnceThenServesFromTheTable() {
        AtomicInteger calls = new AtomicInteger();
        String key = cache.key("summary", Map.of("articleId", 1, "level", "A2"));

        for (int i = 0; i < 3; i++) {
            ArticleSummary result = cache.getOrCompute(key, "summary", "meta/test", ArticleSummary.class, () -> {
                calls.incrementAndGet();
                return new ArticleSummary("Résumé", "Version simple");
            });
            assertThat(result).isEqualTo(new ArticleSummary("Résumé", "Version simple"));
        }

        assertThat(calls).hasValue(1);
        var row = jdbc.queryForMap("SELECT operation, model, value->>'summary' AS summary, pg_typeof(value)::text AS type "
                + "FROM llm_cache WHERE cache_key = ?", key);
        assertThat(row).containsEntry("operation", "summary").containsEntry("model", "meta/test")
                .containsEntry("summary", "Résumé").containsEntry("type", "jsonb");
    }

    @Test
    void keysAreStableAndDependOnEveryInput() {
        String key = cache.key("word_meaning", Map.of("a", 1, "b", "x"));
        assertThat(key).hasSize(64).isEqualTo(cache.key("word_meaning", Map.of("b", "x", "a", 1)));
        assertThat(key).isNotEqualTo(cache.key("word_meaning", Map.of("a", 2, "b", "x")))
                .isNotEqualTo(cache.key("summary", Map.of("a", 1, "b", "x")));
    }

    @Test
    void unreadableEntryIsGeneratedAgainAndReplaced() {
        String key = cache.key("summary", Map.of("articleId", 2));
        jdbc.update("INSERT INTO llm_cache (cache_key, operation, value, model) VALUES (?, 'summary', '[1,2]', 'old')", key);

        ArticleSummary result = cache.getOrCompute(key, "summary", "new", ArticleSummary.class,
                () -> new ArticleSummary("s", "v"));

        assertThat(result.summary()).isEqualTo("s");
        assertThat(jdbc.queryForObject("SELECT model FROM llm_cache WHERE cache_key = ?", String.class, key))
                .isEqualTo("new");
    }
}
