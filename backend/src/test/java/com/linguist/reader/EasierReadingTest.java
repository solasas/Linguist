package com.linguist.reader;

import static org.assertj.core.api.Assertions.assertThat;

import java.util.List;

import org.junit.jupiter.api.Test;

import com.linguist.reader.EasierReading.Load;

class EasierReadingTest {

    @Test
    void sentencesTheLearnerCanReadAreKept() {
        // 2 is easy, 3 has 1 new word in 25 (4%)
        assertThat(EasierReading.tooHard(List.of(new Load(1, 10, 4), new Load(2, 10, 0), new Load(3, 25, 1))))
                .containsExactly(1L);
    }

    @Test
    void headlinesAndCutOffSentencesAreNotRewritten() {
        assertThat(EasierReading.isComplete("Il part. ")).isTrue();
        assertThat(EasierReading.isComplete("« Il part. »")).isTrue();
        assertThat(EasierReading.isComplete("वह घर गया।")).isTrue();
        assertThat(EasierReading.isComplete("Malgré ses ennuis judiciaires, Marine")).isFalse();
        assertThat(EasierReading.tooHard(List.of(new Load(1, 10, 5, false), new Load(2, 10, 5)))).containsExactly(2L);
    }

    @Test
    void anArticleAlreadyWithinTheTargetIsLeftAlone() {
        assertThat(EasierReading.tooHard(List.of(new Load(1, 10, 2), new Load(2, 90, 1)))).isEmpty();
    }

    @Test
    void stopsWithTheHardestOnceTheTargetIsExpected() {
        // 7 new of 100; rewriting 1 is expected to remove 3 → 4%
        assertThat(EasierReading.tooHard(List.of(new Load(1, 10, 5), new Load(2, 20, 2), new Load(3, 70, 0))))
                .containsExactly(1L);
        assertThat(EasierReading.tooHard(List.of(new Load(1, 0, 0)))).isEmpty();
    }
}
