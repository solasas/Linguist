package com.linguist.content;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.time.Instant;
import java.util.Collection;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/**
 * Feed candidates: readable articles in one language that the learner has not opened, newest first. ENRICHED ones
 * are included: they only lack embeddings, so they have no topic and no interest score until those exist.
 */
@Repository
class FeedRepository {

    private static final String ROWS = """
            SELECT c.id, c.title, s.name AS source, c.published_at, c.created_at, c.cefr_estimate,
                   coalesce(c.difficulty_score, 0.5) AS difficulty,
                   coalesce(array_length(regexp_split_to_array(btrim(c.clean_text), '\\s+'), 1), 0) AS words,
                   (SELECT cs.text FROM content_sentences cs
                    WHERE cs.content_item_id = c.id ORDER BY cs.position LIMIT 1) AS first_sentence
            FROM content_items c
            JOIN sources s ON s.id = c.source_id
            WHERE c.status IN ('ENRICHED', 'READY')
            """;

    private static final String CANDIDATES = ROWS + """
              AND c.original_lang = ?
              AND NOT EXISTS (SELECT 1 FROM article_views v WHERE v.user_id = ? AND v.content_item_id = c.id)
            ORDER BY coalesce(c.published_at, c.created_at) DESC, c.id DESC
            LIMIT ?
            """;

    private final JdbcTemplate jdbc;

    FeedRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    record FeedRow(long id, String title, String source, Instant publishedAt, Instant createdAt,
                   String cefrEstimate, double difficulty, int words, String firstSentence) {}

    List<FeedRow> candidates(UUID userId, String lang, int max) {
        return jdbc.query(CANDIDATES, FeedRepository::row, lang, userId, max);
    }

    /** These articles, whether the learner opened them or not. */
    List<FeedRow> rows(Collection<Long> ids) {
        return jdbc.query(ROWS + " AND c.id = ANY (?)", FeedRepository::row, (Object) ids.toArray(Long[]::new));
    }

    /** The language of a readable article. */
    Optional<String> language(long id) {
        return jdbc.queryForList("SELECT original_lang FROM content_items WHERE id = ? AND status IN ('ENRICHED', 'READY')",
                String.class, id).stream().findFirst();
    }

    private static FeedRow row(ResultSet rs, int i) throws SQLException {
        return new FeedRow(rs.getLong("id"), rs.getString("title"), rs.getString("source"),
                instant(rs.getTimestamp("published_at")), instant(rs.getTimestamp("created_at")),
                rs.getString("cefr_estimate"), rs.getDouble("difficulty"), rs.getInt("words"),
                rs.getString("first_sentence"));
    }

    private static Instant instant(Timestamp ts) {
        return ts == null ? null : ts.toInstant();
    }
}
