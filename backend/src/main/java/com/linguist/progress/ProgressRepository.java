package com.linguist.progress;

import java.sql.Timestamp;
import java.time.Instant;
import java.time.LocalDate;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.UUID;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/**
 * Progress figures, all computed with SQL (no model). Days are the learner's local calendar days:
 * timestamps are shifted by offsetMinutes (the app's UTC offset) before taking the date.
 */
@Repository
public class ProgressRepository {

    /** A session that was never ended (app killed) counts for at most this long. */
    static final int MAX_SESSION_MINUTES = 60;
    static final int MASTERED_INTERVAL_DAYS = 21;

    private static final String LOCAL_DATE = "((%s AT TIME ZONE 'UTC') + make_interval(mins => ?))::date";

    private final JdbcTemplate jdbc;

    public ProgressRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    /** Local days (last 400) with any activity: sessions, opened articles, lesson attempts, reviews, chat messages. */
    public Set<LocalDate> activeDays(UUID userId, int offsetMinutes) {
        String sql = "SELECT DISTINCT " + LOCAL_DATE.formatted("t") + """
                 FROM (
                  SELECT started_at AS t FROM learning_sessions WHERE user_id = ?
                  UNION ALL SELECT opened_at FROM article_views WHERE user_id = ?
                  UNION ALL SELECT completed_at FROM lesson_attempts WHERE user_id = ?
                  UNION ALL SELECT last_reviewed_at FROM vocabulary_progress WHERE user_id = ? AND last_reviewed_at IS NOT NULL
                  UNION ALL SELECT m.created_at FROM conversation_messages m JOIN conversations c ON c.id = m.conversation_id
                            WHERE c.user_id = ? AND m.role = 'LEARNER'
                ) activity
                WHERE t > now() - interval '400 days'
                """;
        return new HashSet<>(jdbc.queryForList(sql, LocalDate.class, offsetMinutes, userId, userId, userId, userId, userId));
    }

    /** Whole minutes of sessions inside the learner's current local day; open/unended sessions are capped. */
    public int todayMinutes(UUID userId, int offsetMinutes) {
        Number minutes = jdbc.queryForObject("""
                WITH day AS (
                  SELECT (date_trunc('day', (now() AT TIME ZONE 'UTC') + make_interval(mins => ?))
                          - make_interval(mins => ?)) AT TIME ZONE 'UTC' AS start
                )
                SELECT COALESCE(floor(SUM(GREATEST(0, EXTRACT(EPOCH FROM
                         LEAST(COALESCE(s.ended_at, now()), s.started_at + make_interval(mins => ?), now())
                         - GREATEST(s.started_at, day.start)))) / 60), 0)
                FROM learning_sessions s, day
                WHERE s.user_id = ? AND COALESCE(s.ended_at, now()) > day.start
                """, Number.class, offsetMinutes, offsetMinutes, MAX_SESSION_MINUTES, userId);
        return minutes == null ? 0 : minutes.intValue();
    }

    public record WordCounts(int saved, int mastered, int due) {}

    /** now: the app's clock, as used when due_at was set (the database clock may differ slightly). */
    public WordCounts words(UUID userId, String lang, Instant now) {
        return jdbc.queryForObject("""
                SELECT count(*) AS saved,
                       count(*) FILTER (WHERE p.interval_days >= ?) AS mastered,
                       count(*) FILTER (WHERE p.due_at <= ?) AS due
                FROM vocabulary_progress p JOIN vocabulary_items v ON v.id = p.vocabulary_item_id
                WHERE p.user_id = ? AND v.lang = ?
                """, (rs, i) -> new WordCounts(rs.getInt("saved"), rs.getInt("mastered"), rs.getInt("due")),
                MASTERED_INTERVAL_DAYS, Timestamp.from(now), userId, lang);
    }

    /** averageScore: null when there were no attempts. */
    public record LessonStats(int completed, Double averageScore) {}

    /** Lessons with at least one attempt in the last 7 days, and the average score (0–1) of those attempts. */
    public LessonStats lessonsLast7Days(UUID userId, String lang) {
        return jdbc.queryForObject("""
                SELECT count(DISTINCT a.lesson_id) AS completed, avg(a.score) AS average
                FROM lesson_attempts a JOIN lessons l ON l.id = a.lesson_id
                WHERE a.user_id = ? AND l.target_lang = ? AND a.completed_at > now() - interval '7 days'
                """, (rs, i) -> new LessonStats(rs.getInt("completed"), (Double) rs.getObject("average", Double.class)),
                userId, lang);
    }

    public record CategoryCount(String category, int count) {}

    /** The 3 most frequent mistake categories in the last 14 days (ties: alphabetical). */
    public List<CategoryCount> topMistakes(UUID userId, String lang) {
        return jdbc.query("""
                SELECT category, count(*) AS n FROM learner_mistakes
                WHERE user_id = ? AND lang = ? AND created_at > now() - interval '14 days'
                GROUP BY category ORDER BY n DESC, category LIMIT 3
                """, (rs, i) -> new CategoryCount(rs.getString("category"), rs.getInt("n")), userId, lang);
    }

    /** Articles in lang first opened per local day (days without reading are missing; last 15 days). */
    public Map<LocalDate, Integer> articlesPerDay(UUID userId, String lang, int offsetMinutes) {
        Map<LocalDate, Integer> counts = new HashMap<>();
        jdbc.query("SELECT " + LOCAL_DATE.formatted("v.opened_at") + """
                 AS day, count(*) AS n
                FROM article_views v JOIN content_items c ON c.id = v.content_item_id
                WHERE v.user_id = ? AND c.original_lang = ? AND v.opened_at > now() - interval '15 days'
                GROUP BY day
                """, rs -> {
            counts.put(rs.getObject("day", LocalDate.class), rs.getInt("n"));
        }, offsetMinutes, userId, lang);
        return counts;
    }

    /**
     * Whole minutes of sessions per local day of their start (last 8 days; days without sessions are missing).
     * Unended sessions count for at most MAX_SESSION_MINUTES, like todayMinutes.
     */
    public Map<LocalDate, Integer> minutesPerDay(UUID userId, int offsetMinutes) {
        Map<LocalDate, Integer> minutes = new HashMap<>();
        jdbc.query("SELECT " + LOCAL_DATE.formatted("s.started_at") + """
                 AS day, floor(SUM(GREATEST(0, EXTRACT(EPOCH FROM
                     LEAST(COALESCE(s.ended_at, now()), s.started_at + make_interval(mins => ?), now()) - s.started_at)))
                     / 60) AS minutes
                FROM learning_sessions s
                WHERE s.user_id = ? AND s.started_at > now() - interval '8 days'
                GROUP BY day
                """, rs -> {
            minutes.put(rs.getObject("day", LocalDate.class), rs.getInt("minutes"));
        }, offsetMinutes, MAX_SESSION_MINUTES, userId);
        return minutes;
    }
}
