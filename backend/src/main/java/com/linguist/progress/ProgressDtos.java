package com.linguist.progress;

import java.time.Instant;
import java.time.LocalDate;
import java.util.List;

import jakarta.validation.constraints.NotNull;

public final class ProgressDtos {

    private ProgressDtos() {}

    /** The CEFR level is what the learner chose during onboarding; nothing measures it yet. */
    public static final String SELF_REPORTED = "SELF_REPORTED";

    /**
     * GET /api/progress. streakDays: consecutive local days with any activity, ending today (or yesterday while
     * today has none yet). Lesson figures cover the last 7 days, weak areas the last 14, articlesPerDay the last
     * 14 local days (oldest first, zeros included). averageLessonScore: 0–1, null without attempts.
     * week: the last 7 local days with minutes learned and activity (for the week strip and chart).
     */
    public record ProgressView(String language, String cefrLevel, String cefrLevelSource, int streakDays,
                               boolean activeToday, int todayMinutes, Integer dailyGoalMinutes, int wordsSaved,
                               int wordsMastered, int wordsDue, int lessonsCompleted, Double averageLessonScore,
                               List<WeakArea> weakAreas, List<DayCount> articlesPerDay, List<DayMinutes> week) {}

    /** One of the last 7 local days (oldest first, today last): minutes of sessions and whether anything was done. */
    public record DayMinutes(LocalDate date, int minutes, boolean active) {}

    public record WeakArea(String category, int count) {}

    public record DayCount(LocalDate date, int count) {}

    /** POST /api/sessions/start */
    public record StartSessionRequest(@NotNull LearningSession.Kind kind) {}

    /** endedAt is null while the session is open. */
    public record SessionView(long id, String kind, Instant startedAt, Instant endedAt) {}
}
