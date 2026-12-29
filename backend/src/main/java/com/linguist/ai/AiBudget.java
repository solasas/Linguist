package com.linguist.ai;

import java.sql.Date;
import java.time.Instant;
import java.time.LocalDate;
import java.time.ZoneOffset;
import java.util.List;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.web.context.request.RequestAttributes;
import org.springframework.web.context.request.RequestContextHolder;

/**
 * Daily model-call budget per learner (table ai_usage, UTC days). {@link AiBudgetAdvisor} calls {@link #consume}
 * before every model call, so cache hits are free. The learner is the one making the current HTTP request
 * (set by auth.CurrentUserArgumentResolver); calls outside a learner's request (e.g. the admin review export,
 * which runs on its own threads) are not counted.
 */
@Service
public class AiBudget {

    /** Request attribute holding the current learner's id (UUID). */
    public static final String USER_ATTRIBUTE = AiBudget.class.getName() + ".user";

    private final JdbcTemplate jdbc;
    private final int dailyCalls;

    public AiBudget(JdbcTemplate jdbc, @Value("${linguist.limits.ai-calls-per-day}") int dailyCalls) {
        this.jdbc = jdbc;
        this.dailyCalls = dailyCalls;
    }

    /** Remembers who is making the current request, for {@link #consume()}. */
    public static void setCurrentUser(UUID userId) {
        RequestAttributes attributes = RequestContextHolder.getRequestAttributes();
        if (attributes != null) {
            attributes.setAttribute(USER_ATTRIBUTE, userId, RequestAttributes.SCOPE_REQUEST);
        }
    }

    /** Counts one model call for the current learner; throws AiBudgetExceededException when today's budget is used. */
    public void consume() {
        RequestAttributes attributes = RequestContextHolder.getRequestAttributes();
        Object user = attributes == null ? null : attributes.getAttribute(USER_ATTRIBUTE, RequestAttributes.SCOPE_REQUEST);
        if (user instanceof UUID userId) {
            consume(userId, LocalDate.now(ZoneOffset.UTC));
        }
    }

    /** Atomic: increments only while under the limit, so parallel requests cannot overshoot it. */
    void consume(UUID userId, LocalDate day) {
        List<Integer> counted = jdbc.queryForList("""
                INSERT INTO ai_usage (user_id, day, calls) VALUES (?, ?, 1)
                ON CONFLICT (user_id, day) DO UPDATE SET calls = ai_usage.calls + 1 WHERE ai_usage.calls < ?
                RETURNING calls
                """, Integer.class, userId, Date.valueOf(day), dailyCalls);
        if (counted.isEmpty()) {
            Instant resetsAt = day.plusDays(1).atStartOfDay(ZoneOffset.UTC).toInstant();
            throw new AiBudgetExceededException(dailyCalls, resetsAt);
        }
    }

    /** Whether the learner has used less than half of today's calls: only then are answers fetched ahead of a tap. */
    public boolean allowsPreloading(UUID userId) {
        List<Integer> used = jdbc.queryForList("SELECT calls FROM ai_usage WHERE user_id = ? AND day = ?",
                Integer.class, userId, Date.valueOf(LocalDate.now(ZoneOffset.UTC)));
        return used.isEmpty() || used.getFirst() < dailyCalls / 2;
    }

    public int dailyCalls() {
        return dailyCalls;
    }
}
