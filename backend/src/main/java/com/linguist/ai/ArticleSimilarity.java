package com.linguist.ai;

import java.util.Collection;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

import org.springframework.jdbc.core.namedparam.MapSqlParameterSource;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;
import org.springframework.stereotype.Service;

/**
 * How close whole articles are to each other: the cosine similarity of their average chunk vectors in vector_store
 * (written by the pipeline, see InterestMatcher). Only vectors from the same embedding model are compared.
 */
@Service
public class ArticleSimilarity {

    private static final String PAIRS = """
            WITH v AS MATERIALIZED (
                SELECT (metadata->>'content_item_id')::bigint AS id, metadata->>'embedding_model' AS model,
                       avg(embedding) AS e
                FROM vector_store
                WHERE metadata->>'lang' = :lang AND (metadata->>'content_item_id')::bigint IN (:ids)
                GROUP BY 1, 2)
            SELECT a.id AS a, b.id AS b, 1 - (a.e <=> b.e) AS similarity
            FROM v a JOIN v b ON a.id < b.id AND a.model = b.model
            WHERE 1 - (a.e <=> b.e) >= :min
            """;

    private static final String EMBEDDED = """
            SELECT DISTINCT (metadata->>'content_item_id')::bigint AS id FROM vector_store
            WHERE metadata->>'lang' = :lang AND (metadata->>'content_item_id')::bigint IN (:ids)
            """;

    private final NamedParameterJdbcTemplate jdbc;

    public ArticleSimilarity(NamedParameterJdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    /** a &lt; b */
    public record Pair(long a, long b, double similarity) {}

    /** Pairs of these articles that are at least min similar. */
    public List<Pair> pairs(String lang, Collection<Long> articleIds, double min) {
        if (articleIds.isEmpty()) {
            return List.of();
        }
        return jdbc.query(PAIRS, params(lang, articleIds).addValue("min", min),
                (rs, i) -> new Pair(rs.getLong("a"), rs.getLong("b"), rs.getDouble("similarity")));
    }

    /** Which of these articles have vectors at all. */
    public Set<Long> embedded(String lang, Collection<Long> articleIds) {
        if (articleIds.isEmpty()) {
            return Set.of();
        }
        return new HashSet<>(jdbc.query(EMBEDDED, params(lang, articleIds), (rs, i) -> rs.getLong("id")));
    }

    private static MapSqlParameterSource params(String lang, Collection<Long> ids) {
        return new MapSqlParameterSource().addValue("lang", lang).addValue("ids", ids);
    }
}
