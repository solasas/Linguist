package com.linguist.progress;

import static org.assertj.core.api.Assertions.assertThat;

import java.time.LocalDate;
import java.util.Set;

import org.junit.jupiter.api.Test;

class StreakCalculatorTest {

    static final LocalDate TODAY = LocalDate.of(2026, 11, 27);

    static LocalDate ago(int days) {
        return TODAY.minusDays(days);
    }

    @Test
    void countsConsecutiveDaysEndingToday() {
        assertThat(StreakCalculator.streak(Set.of(TODAY, ago(1), ago(2), ago(4)), TODAY)).isEqualTo(3);
    }

    @Test
    void aStreakEndingYesterdayIsStillAliveToday() {
        assertThat(StreakCalculator.streak(Set.of(ago(1), ago(2)), TODAY)).isEqualTo(2);
    }

    @Test
    void aMissedDayEndsTheStreak() {
        assertThat(StreakCalculator.streak(Set.of(ago(2), ago(3)), TODAY)).isZero();
        assertThat(StreakCalculator.streak(Set.of(), TODAY)).isZero();
        assertThat(StreakCalculator.streak(Set.of(TODAY), TODAY)).isEqualTo(1);
    }
}
