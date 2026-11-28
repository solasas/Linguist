package com.linguist.vocab;

import java.util.Collection;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

import org.springframework.jdbc.core.namedparam.MapSqlParameterSource;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;
import org.springframework.stereotype.Service;

import com.linguist.profile.CefrLevel;

/**
 * Which words in an article a learner probably knows, in plain code: a word counts as known when it is among the
 * most frequent words of the language for the learner's level (wordfreq rank from the pipeline), or when the
 * learner has learned it in spaced repetition (interval of at least {@link #LEARNED_INTERVAL_DAYS} days).
 * Only the words the pipeline stores per article are counted (nouns, verbs, adjectives, adverbs; no stop words or
 * names), so short function words always count as known.
 */
@Service
public class KnownWords {

    /** The same threshold the app uses for "mastered". */
    public static final int LEARNED_INTERVAL_DAYS = 21;

    private static final String KNOWN = """
            ((vi.frequency_rank IS NOT NULL AND vi.frequency_rank <= :maxRank)
             OR EXISTS (SELECT 1 FROM vocabulary_progress vp
                        WHERE vp.user_id = :userId AND vp.vocabulary_item_id = vi.id
                          AND vp.interval_days >= :learnedDays))
            """;

    private final NamedParameterJdbcTemplate jdbc;

    public KnownWords(NamedParameterJdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    /** Most frequent words a learner at level is expected to know (rank 1 = most frequent). */
    public static int maxKnownRank(CefrLevel level) {
        return switch (level) {
            case A1 -> 1_000;
            case A2 -> 2_000;
            case B1 -> 4_000;
            case B2 -> 8_000;
            case C1 -> 16_000;
            case C2 -> 32_000;
        };
    }

    /** Per article: word occurrences the learner probably does not know, and how many different words those are. */
    public record Unknown(int occurrences, int distinctWords) {}

    public Map<Long, Unknown> unknown(UUID userId, CefrLevel level, Collection<Long> articleIds) {
        Map<Long, Unknown> result = new HashMap<>();
        if (articleIds.isEmpty()) {
            return result;
        }
        jdbc.query("""
                SELECT cv.content_item_id AS id, count(*) AS occurrences, count(DISTINCT cv.vocabulary_item_id) AS words
                FROM content_vocabulary cv JOIN vocabulary_items vi ON vi.id = cv.vocabulary_item_id
                WHERE cv.content_item_id IN (:ids) AND NOT""" + KNOWN + """
                GROUP BY cv.content_item_id
                """, params(userId, level).addValue("ids", articleIds),
                rs -> {
                    result.put(rs.getLong("id"), new Unknown(rs.getInt("occurrences"), rs.getInt("words")));
                });
        return result;
    }

    /** A new word's place in a sentence: [start, end) character offsets into the sentence text. */
    public record Span(int start, int end) {}

    /** New-to-the-learner words of one article, by sentence id, in text order. */
    public Map<Long, List<Span>> newWordSpans(UUID userId, CefrLevel level, long articleId) {
        Map<Long, List<Span>> result = new HashMap<>();
        jdbc.query("""
                SELECT cv.sentence_id, cv.char_start, cv.char_end
                FROM content_vocabulary cv JOIN vocabulary_items vi ON vi.id = cv.vocabulary_item_id
                WHERE cv.content_item_id = :articleId AND NOT""" + KNOWN + """
                ORDER BY cv.sentence_id, cv.char_start
                """, params(userId, level).addValue("articleId", articleId),
                rs -> {
                    result.computeIfAbsent(rs.getLong("sentence_id"), k -> new java.util.ArrayList<>())
                            .add(new Span(rs.getInt("char_start"), rs.getInt("char_end")));
                });
        return result;
    }

    /** Share of an article's words the learner probably knows, 0–100. */
    public static int knownPercent(int totalWords, int unknownOccurrences) {
        if (totalWords <= 0) {
            return 100;
        }
        int known = Math.max(0, totalWords - unknownOccurrences);
        return (int) Math.round(100.0 * known / totalWords);
    }

    private static MapSqlParameterSource params(UUID userId, CefrLevel level) {
        return new MapSqlParameterSource().addValue("userId", userId).addValue("maxRank", maxKnownRank(level))
                .addValue("learnedDays", LEARNED_INTERVAL_DAYS);
    }
}
