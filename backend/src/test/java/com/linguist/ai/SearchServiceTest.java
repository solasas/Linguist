package com.linguist.ai;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.Mockito.when;

import java.util.Arrays;
import java.util.List;
import java.util.UUID;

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
import com.linguist.config.InvalidRequestException;

/**
 * Inserts chunks exactly the way /pipeline does (pipeline/pipeline/embed.py: INSERT_CHUNK and its metadata)
 * and searches them through the real PgVectorStore, so the Python and Java sides stay compatible.
 * Only the EmbeddingModel is mocked: the query vector is chosen to be close to one of the chunks.
 */
@SpringBootTest
@ActiveProfiles("test")
@Import(TestcontainersConfiguration.class)
class SearchServiceTest {

    static final int DIMS = 1024;

    @Autowired SearchService search;
    @Autowired JdbcTemplate jdbc;
    @MockitoBean EmbeddingModel embeddingModel;

    @BeforeEach
    void clean() {
        jdbc.execute("TRUNCATE vector_store");
        when(embeddingModel.dimensions()).thenReturn(DIMS);
    }

    /** One-hot style vectors: chunks with different hot indexes are far apart under cosine distance. */
    static float[] vector(int hot) {
        float[] v = new float[DIMS];
        Arrays.fill(v, 0.001f);
        v[hot] = 1f;
        return v;
    }

    static String literal(float[] v) {
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < v.length; i++) {
            sb.append(i == 0 ? "" : ",").append(v[i]);
        }
        return sb.append(']').toString();
    }

    /** Same statement and metadata keys as the pipeline's INSERT_CHUNK. */
    void insertLikeThePipeline(String content, long itemId, String lang, String cefr, int position,
                               long firstSentenceId, float[] embedding) {
        jdbc.update("""
                INSERT INTO vector_store (id, content, metadata, embedding)
                VALUES (?, ?, CAST(? AS json), CAST(? AS vector))
                """, UUID.randomUUID(), content,
                """
                {"content_item_id": %d, "lang": "%s", "cefr": "%s", "position": %d, "first_sentence_id": %d,
                 "embedding_model": "nvidia/nemotron-3.5-embed-1b"}""".formatted(itemId, lang, cefr, position, firstSentenceId),
                literal(embedding));
    }

    @Test
    void findsTheChunkClosestToTheQuery() {
        insertLikeThePipeline("Die Bahn erhöht die Preise für Fahrkarten.", 11, "de", "B1", 0, 110, vector(1));
        insertLikeThePipeline("Der FC Bayern gewinnt das Spiel in München.", 12, "de", "B1", 2, 125, vector(2));
        when(embeddingModel.embed("Zugtickets werden teurer")).thenReturn(vector(1));

        List<SearchService.ChunkMatch> results = search.searchChunks("Zugtickets werden teurer", "de", List.of("B1"), 2);

        assertThat(results).hasSize(2);
        SearchService.ChunkMatch best = results.getFirst();
        assertThat(best.content()).isEqualTo("Die Bahn erhöht die Preise für Fahrkarten.");
        assertThat(best.contentItemId()).isEqualTo(11);
        assertThat(best.lang()).isEqualTo("de");
        assertThat(best.cefr()).isEqualTo("B1");
        assertThat(best.position()).isZero();
        assertThat(best.firstSentenceId()).isEqualTo(110);
        assertThat(best.score()).isGreaterThan(results.get(1).score());
        assertThat(UUID.fromString(best.id())).isNotNull();
    }

    @Test
    void filtersByLanguageAndCefrLevel() {
        float[] same = vector(3);
        insertLikeThePipeline("Le train coûte plus cher.", 21, "fr", "B1", 0, 210, same);
        insertLikeThePipeline("Die Bahn wird teurer.", 22, "de", "A2", 0, 220, same);
        insertLikeThePipeline("Die Deutsche Bahn kündigt Preiserhöhungen an.", 23, "de", "C1", 0, 230, same);
        when(embeddingModel.embed("Bahn")).thenReturn(same);

        assertThat(search.searchChunks("Bahn", "de", List.of("A2", "B1"), 5))
                .extracting(SearchService.ChunkMatch::contentItemId).containsExactly(22L);
        assertThat(search.searchChunks("Bahn", "de", List.of(), 5))
                .extracting(SearchService.ChunkMatch::contentItemId).containsExactlyInAnyOrder(22L, 23L);
        assertThat(search.searchChunks("Bahn", "fr", List.of("B1"), 5))
                .extracting(SearchService.ChunkMatch::contentItemId).containsExactly(21L);
        assertThat(search.searchChunks("Bahn", "de", List.of("C2"), 5)).isEmpty();
    }

    @Test
    void respectsTopK() {
        for (int i = 0; i < 4; i++) {
            insertLikeThePipeline("Satz " + i, 30 + i, "de", "B2", 0, 300 + i, vector(4 + i));
        }
        when(embeddingModel.embed("Satz")).thenReturn(vector(4));

        assertThat(search.searchChunks("Satz", "de", List.of("B2"), 2)).hasSize(2);
    }

    @Test
    void rejectsInvalidArguments() {
        assertThatThrownBy(() -> search.searchChunks(" ", "de", List.of(), 5)).isInstanceOf(InvalidRequestException.class);
        assertThatThrownBy(() -> search.searchChunks("x", "German", List.of(), 5)).isInstanceOf(InvalidRequestException.class);
        assertThatThrownBy(() -> search.searchChunks("x", "de", List.of("B3"), 5)).isInstanceOf(InvalidRequestException.class);
        assertThatThrownBy(() -> search.searchChunks("x", "de", List.of(), 0)).isInstanceOf(InvalidRequestException.class);
        assertThatThrownBy(() -> search.searchChunks("x", "de", List.of(), SearchService.MAX_TOP_K + 1))
                .isInstanceOf(InvalidRequestException.class);
    }

    @Test
    void filterUsesLangAndCefrKeys() {
        assertThat(SearchService.filter("de", List.of("A2", "B1")).toString()).contains("lang", "cefr", "A2", "B1");
        assertThat(SearchService.filter("de", List.of()).toString()).contains("lang").doesNotContain("cefr");
    }
}
