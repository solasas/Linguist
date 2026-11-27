package com.linguist.progress;

import java.time.LocalDate;
import java.util.Set;

/** Plain-code streak: consecutive active days up to today (or up to yesterday while today is still open). */
public final class StreakCalculator {

    private StreakCalculator() {}

    public static int streak(Set<LocalDate> activeDays, LocalDate today) {
        LocalDate day = activeDays.contains(today) ? today : today.minusDays(1);
        int streak = 0;
        while (activeDays.contains(day)) {
            streak++;
            day = day.minusDays(1);
        }
        return streak;
    }
}
