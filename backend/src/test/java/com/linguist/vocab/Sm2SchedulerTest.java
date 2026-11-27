package com.linguist.vocab;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

import java.time.Duration;
import java.time.Instant;

import org.junit.jupiter.api.Test;

import com.linguist.vocab.Sm2Scheduler.Result;
import com.linguist.vocab.Sm2Scheduler.State;

class Sm2SchedulerTest {

    static final Instant NOW = Instant.parse("2026-11-27T10:00:00Z");
    final Sm2Scheduler sm2 = new Sm2Scheduler();

    static Instant days(int n) {
        return NOW.plus(Duration.ofDays(n));
    }

    @Test
    void grade0ResetsRepetitionsKeepsEaseAndComesBackTomorrow() {
        Result r = sm2.review(new State(2.2, 15, 4), 0, NOW);
        assertThat(r.state()).isEqualTo(new State(2.2, 1, 0));
        assertThat(r.dueAt()).isEqualTo(days(1));
    }

    @Test
    void grade3PassesButLowersEase() {
        // ease 2.5 + 0.1 - 2 * (0.08 + 2 * 0.02) = 2.36
        Result first = sm2.review(State.initial(), 3, NOW);
        assertThat(first.state()).isEqualTo(new State(2.36, 1, 1));
        assertThat(first.dueAt()).isEqualTo(days(1));

        Result second = sm2.review(first.state(), 3, NOW);
        assertThat(second.state()).isEqualTo(new State(2.22, 6, 2));
        assertThat(second.dueAt()).isEqualTo(days(6));

        Result third = sm2.review(second.state(), 3, NOW); // 6 x 2.22 = 13.32 -> 13
        assertThat(third.state()).isEqualTo(new State(2.08, 13, 3));
    }

    @Test
    void grade5RaisesEaseAndGrowsTheInterval() {
        Result first = sm2.review(State.initial(), 5, NOW);
        assertThat(first.state()).isEqualTo(new State(2.6, 1, 1));
        Result second = sm2.review(first.state(), 5, NOW);
        assertThat(second.state()).isEqualTo(new State(2.7, 6, 2));
        Result third = sm2.review(second.state(), 5, NOW); // 6 x 2.7 = 16.2 -> 16
        assertThat(third.state()).isEqualTo(new State(2.8, 16, 3));
        assertThat(third.dueAt()).isEqualTo(days(16));
    }

    @Test
    void grade4KeepsEase() {
        assertThat(sm2.review(State.initial(), 4, NOW).state()).isEqualTo(new State(2.5, 1, 1));
    }

    @Test
    void easeNeverDropsBelowTheMinimum() {
        State state = new State(1.35, 6, 2);
        assertThat(sm2.review(state, 3, NOW).state().ease()).isEqualTo(Sm2Scheduler.MIN_EASE);
    }

    @Test
    void gradesOutsideZeroToFiveAreRejected() {
        assertThatThrownBy(() -> sm2.review(State.initial(), 6, NOW)).isInstanceOf(IllegalArgumentException.class);
        assertThatThrownBy(() -> sm2.review(State.initial(), -1, NOW)).isInstanceOf(IllegalArgumentException.class);
    }
}
