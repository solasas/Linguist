package com.linguist.ai;

import java.util.Collection;
import java.util.HashMap;
import java.util.Map;

import org.springframework.jdbc.core.namedparam.MapSqlParameterSource;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;
import org.springframework.stereotype.Service;

/**
 * Similarity between a learner's stored interest vector and the article chunks in vector_store.
 * PgVectorStore.similaritySearch only takes query text (it would embed the interests again on every call),
 * so this compares the stored vector directly with pgvector's cosine distance, using the same metadata
 * the pipeline writes (embed.py CHUNK_METADATA_KEYS). Only chunks from the same embedding model are compared.
 */
@Service
public class InterestMatcher {

    private static final String SQL = """
            SELECT (metadata->>'content_item_id')::bigint AS id,
                   max(1 - (embedding <=> CAST(:vector AS vector))) AS similarity
            FROM vector_store
            WHERE metadata->>'lang' = :lang
              AND metadata->>'embedding_model' = :model
              AND (metadata->>'content_item_id')::bigint IN (:ids)
            GROUP BY 1
            """;

    private final NamedParameterJdbcTemplate jdbc;

    public InterestMatcher(NamedParameterJdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    /**
     * For each candidate article in lang: the cosine similarity (1 - distance) of its closest chunk to the
     * interest vector. Articles without chunks from that model are missing from the map.
     */
    public Map<Long, Double> articleSimilarities(String vector, String model, String lang, Collection<Long> articleIds) {
        Map<Long, Double> result = new HashMap<>();
        if (vector == null || articleIds.isEmpty()) {
            return result;
        }
        MapSqlParameterSource params = new MapSqlParameterSource()
                .addValue("vector", vector).addValue("model", model).addValue("lang", lang)
                .addValue("ids", articleIds);
        jdbc.query(SQL, params, rs -> {
            result.put(rs.getLong("id"), rs.getDouble("similarity"));
        });
        return result;
    }
}
