package com.linguist.vocab;

import java.time.Duration;
import java.time.Instant;

/**
 * SuperMemo SM-2 spaced repetition. Plain Java (no Spring), so it is easy to test.
 *
 * <ul>
 *   <li>grade 0–5: 0–2 = not remembered, 3 = remembered with difficulty, 4 = good, 5 = easy;</li>
 *   <li>grade &lt; 3: repetitions restart at 0 and the word comes back after 1 day; ease is unchanged;</li>
 *   <li>grade ≥ 3: interval 1 day, then 6 days, then previous interval × ease (rounded); repetitions + 1;
 *       ease += 0.1 − (5 − grade) × (0.08 + (5 − grade) × 0.02), never below 1.3.</li>
 * </ul>
 * The interval uses the ease from before this review, as in the original algorithm.
 */
public final class Sm2Scheduler {

    public static final double MIN_EASE = 1.3;
    public static final double INITIAL_EASE = 2.5;
    public static final int MIN_GRADE = 0;
    public static final int MAX_GRADE = 5;

    /** A word's scheduling state. */
    public record State(double ease, int intervalDays, int repetitions) {
        public static State initial() {
            return new State(INITIAL_EASE, 0, 0);
        }
    }

    /** The state after a review, and when the word is due next. */
    public record Result(State state, Instant dueAt) {}

    public Result review(State current, int grade, Instant now) {
        if (grade < MIN_GRADE || grade > MAX_GRADE) {
            throw new IllegalArgumentException("grade must be between 0 and 5, got " + grade);
        }
        State next;
        if (grade < 3) {
            next = new State(current.ease(), 1, 0);
        } else {
            int interval = switch (current.repetitions()) {
                case 0 -> 1;
                case 1 -> 6;
                default -> (int) Math.round(Math.max(current.intervalDays(), 1) * current.ease());
            };
            int miss = MAX_GRADE - grade;
            double ease = Math.max(MIN_EASE, current.ease() + 0.1 - miss * (0.08 + miss * 0.02));
            next = new State(round(ease), interval, current.repetitions() + 1);
        }
        return new Result(next, now.plus(Duration.ofDays(next.intervalDays())));
    }

    /** Avoids float noise such as 2.5999999 in stored values. */
    private static double round(double ease) {
        return Math.round(ease * 1000) / 1000.0;
    }
}
