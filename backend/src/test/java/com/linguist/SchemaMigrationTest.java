package com.linguist;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.when;

import java.util.Arrays;
import java.util.List;
import java.util.UUID;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.ai.document.Document;
import org.springframework.ai.embedding.EmbeddingModel;
import org.springframework.ai.vectorstore.SearchRequest;
import org.springframework.ai.vectorstore.VectorStore;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.context.annotation.Import;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.context.bean.override.mockito.MockitoBean;

/** Flyway V1 is the single source of truth; the context also runs Hibernate ddl validation for every entity. */
@SpringBootTest
@ActiveProfiles("test")
@Import(TestcontainersConfiguration.class)
class SchemaMigrationTest {

    static final List<String> TABLES = List.of("users", "learner_profiles", "learner_languages", "sources",
            "content_items", "content_sentences", "vocabulary_items", "content_vocabulary",
            "vocabulary_progress", "ingestion_jobs", "vector_store", "llm_cache", "lessons", "lesson_attempts", "article_views", "conversations", "conversation_messages", "learner_mistakes", "spring_ai_chat_memory", "learning_sessions", "ai_usage", "feedback",
            "sentences_seen", "word_taps", "tap_models");

    @Autowired JdbcTemplate jdbc;
    @Autowired VectorStore vectorStore;
    @MockitoBean EmbeddingModel embeddingModel;

    @Autowired com.linguist.content.ContentItemRepository contentItems;

    /** Keeps the sources seeded by V2; removes everything tests add. */
    @BeforeEach
    void clean() {
        jdbc.execute("TRUNCATE " + String.join(", ", TABLES.stream().filter(t -> !t.equals("sources")).toList())
                + " RESTART IDENTITY CASCADE");
        jdbc.update("DELETE FROM sources WHERE name = 'Test'");
    }

    @Test
    void flywayAppliedAllMigrations() {
        assertThat(jdbc.queryForObject(
                "SELECT count(*) FROM flyway_schema_history WHERE success = false", Integer.class)).isZero();
        assertThat(jdbc.queryForList(
                "SELECT version FROM flyway_schema_history WHERE success ORDER BY installed_rank", String.class))
                .containsExactly("1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19");
    }

    @Test
    void allTablesExist() {
        assertThat(jdbc.queryForList(
                "SELECT table_name FROM information_schema.tables WHERE table_schema = 'public'", String.class))
                .containsAll(TABLES);
    }

    @Test
    void vectorStoreHasPgVectorStoreLayoutAndHnswCosineIndex() {
        assertThat(jdbc.queryForList("""
                SELECT column_name || ':' || format_type(a.atttypid, a.atttypmod)
                FROM information_schema.columns c
                JOIN pg_attribute a ON a.attrelid = 'vector_store'::regclass AND a.attname = c.column_name
                WHERE c.table_name = 'vector_store' ORDER BY c.ordinal_position
                """, String.class))
                .containsExactly("id:uuid", "content:text", "metadata:json", "embedding:vector(1024)");
        assertThat(jdbc.queryForObject(
                "SELECT indexdef FROM pg_indexes WHERE tablename = 'vector_store' AND indexdef LIKE '%hnsw%'",
                String.class)).contains("vector_cosine_ops");
    }

    @Test
    void pgVectorStoreCanSearchRowsWrittenLikeThePipelineDoes() {
        String vector = "[" + String.join(",", java.util.Collections.nCopies(1024, "0.01")) + "]";
        jdbc.update("""
                INSERT INTO vector_store (content, metadata, embedding)
                VALUES ('Le gouvernement présente un plan.',
                        '{"content_item_id": 7, "lang": "fr", "cefr": "B1", "position": 0,
                          "first_sentence_id": 70, "embedding_model": "nvidia/nemotron-3.5-embed-1b"}', CAST(? AS vector))
                """, vector);
        float[] query = new float[1024];
        Arrays.fill(query, 0.01f);
        when(embeddingModel.embed(anyString())).thenReturn(query);
        when(embeddingModel.dimensions()).thenReturn(1024);

        List<Document> results = vectorStore.similaritySearch(
                SearchRequest.builder().query("politique").topK(3).filterExpression("lang == 'fr'").build());

        assertThat(results).hasSize(1);
        assertThat(results.getFirst().getMetadata()).containsEntry("cefr", "B1");
    }

    @Test
    void seededSourcesWithZeitAndLeMondeDeactivatedByV4AndHindiAddedByV16() {
        assertThat(jdbc.queryForList(
                "SELECT lang || ':' || count(*) FROM sources WHERE name <> 'Test' GROUP BY lang ORDER BY lang",
                String.class)).containsExactly("de:5", "fr:5", "hi:3");
        assertThat(jdbc.queryForList(
                "SELECT lang || ':' || count(*) FROM sources WHERE active AND name <> 'Test' GROUP BY lang ORDER BY lang",
                String.class)).containsExactly("de:4", "fr:4", "hi:3");
        assertThat(jdbc.queryForList("SELECT name FROM sources WHERE NOT active ORDER BY name", String.class))
                .containsExactly("Die Zeit", "Le Monde");
    }

    @Test
    void statusUsesUppercaseEnumValuesAndMapsToContentStatus() {
        long sourceId = insertSource("fr", "https://a.example/rss");
        assertThatThrownBy(() -> insertItem(sourceId, "a", null, "ingested"))
                .isInstanceOf(DataIntegrityViolationException.class);
        long id = jdbc.queryForObject("""
                INSERT INTO content_items (source_id, url, title, original_lang, clean_text, content_hash)
                VALUES (?, 'https://example.com/default', 'Titre', 'fr', 'Texte.', ?) RETURNING id
                """, Long.class, sourceId, "d".repeat(64));
        assertThat(contentItems.findById(id).orElseThrow().getStatus())
                .isEqualTo(com.linguist.content.ContentStatus.INGESTED);
        // V5: the last pipeline stage is READY; the old EMBEDDED value is no longer allowed.
        assertThatThrownBy(() -> insertItem(sourceId, "e", null, "EMBEDDED"))
                .isInstanceOf(DataIntegrityViolationException.class);
        assertThat(contentItems.findById(insertItem(sourceId, "r", null, "READY")).orElseThrow().getStatus())
                .isEqualTo(com.linguist.content.ContentStatus.READY);
    }

    @Test
    void languagesMustBeBcp47Tags() {
        assertThatThrownBy(() -> insertSource("French", "https://a.example/rss"))
                .isInstanceOf(DataIntegrityViolationException.class);
        assertThat(insertSource("fr-CA", "https://b.example/rss")).isPositive();
    }

    @Test
    void cefrAndStatusAreConstrained() {
        long sourceId = insertSource("fr", "https://a.example/rss");
        assertThatThrownBy(() -> insertItem(sourceId, "a", "D1", "INGESTED"))
                .isInstanceOf(DataIntegrityViolationException.class);
        assertThatThrownBy(() -> insertItem(sourceId, "b", "B1", "done"))
                .isInstanceOf(DataIntegrityViolationException.class);
        assertThat(insertItem(sourceId, "c", "B1", "INGESTED")).isPositive();
    }

    @Test
    void uniqueKeysFromTheSpec() {
        UUID user = UUID.randomUUID();
        jdbc.update("INSERT INTO users (id, email) VALUES (?, 'a@example.com')", user);
        jdbc.update("INSERT INTO learner_languages (user_id, target_lang, cefr_level) VALUES (?, 'fr', 'A2')", user);
        assertThatThrownBy(() -> jdbc.update(
                "INSERT INTO learner_languages (user_id, target_lang, cefr_level) VALUES (?, 'fr', 'B1')", user))
                .isInstanceOf(DataIntegrityViolationException.class);

        jdbc.update("INSERT INTO vocabulary_items (lang, lemma, pos) VALUES ('fr', 'plan', 'NOUN')");
        assertThatThrownBy(() -> jdbc.update(
                "INSERT INTO vocabulary_items (lang, lemma, pos) VALUES ('fr', 'plan', 'NOUN')"))
                .isInstanceOf(DataIntegrityViolationException.class);
    }

    @Test
    void deletingContentItemCascadesToSentencesAndVocabularyOccurrences() {
        long itemId = insertItem(insertSource("fr", "https://a.example/rss"), "x", null, "INGESTED");
        Long sentenceId = jdbc.queryForObject("""
                INSERT INTO content_sentences (content_item_id, position, text, char_start, char_end)
                VALUES (?, 0, 'Bonjour le monde.', 0, 17) RETURNING id
                """, Long.class, itemId);
        Long vocabId = jdbc.queryForObject(
                "INSERT INTO vocabulary_items (lang, lemma, pos) VALUES ('fr', 'bonjour', 'INTJ') RETURNING id",
                Long.class);
        jdbc.update("""
                INSERT INTO content_vocabulary (content_item_id, vocabulary_item_id, sentence_id, surface_form,
                                                char_start, char_end)
                VALUES (?, ?, ?, 'Bonjour', 0, 7)
                """, itemId, vocabId, sentenceId);

        jdbc.update("DELETE FROM content_items WHERE id = ?", itemId);

        assertThat(jdbc.queryForObject("SELECT count(*) FROM content_sentences", Integer.class)).isZero();
        assertThat(jdbc.queryForObject("SELECT count(*) FROM content_vocabulary", Integer.class)).isZero();
        assertThat(jdbc.queryForObject("SELECT count(*) FROM vocabulary_items", Integer.class)).isOne();
    }

    private long insertSource(String lang, String url) {
        return jdbc.queryForObject(
                "INSERT INTO sources (name, feed_url, lang) VALUES ('Test', ?, ?) RETURNING id", Long.class, url, lang);
    }

    private long insertItem(long sourceId, String key, String cefr, String status) {
        return jdbc.queryForObject("""
                INSERT INTO content_items (source_id, url, title, original_lang, clean_text, content_hash,
                                           cefr_estimate, status)
                VALUES (?, ?, 'Titre', 'fr', 'Texte.', ?, ?, ?) RETURNING id
                """, Long.class, sourceId, "https://example.com/" + key, key.repeat(64).substring(0, 64), cefr, status);
    }
}
