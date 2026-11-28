package com.linguist.vocab;

import static org.assertj.core.api.Assertions.assertThat;

import org.junit.jupiter.api.Test;

import com.linguist.profile.CefrLevel;

class KnownWordsTest {

    @Test
    void higherLevelsKnowMoreOfTheFrequencyList() {
        int previous = 0;
        for (CefrLevel level : CefrLevel.values()) {
            assertThat(KnownWords.maxKnownRank(level)).isGreaterThan(previous);
            previous = KnownWords.maxKnownRank(level);
        }
        assertThat(KnownWords.maxKnownRank(CefrLevel.B1)).isEqualTo(4_000);
    }

    @Test
    void knownPercentRoundsAndStaysBetweenZeroAndHundred() {
        assertThat(KnownWords.knownPercent(9, 2)).isEqualTo(78);
        assertThat(KnownWords.knownPercent(100, 0)).isEqualTo(100);
        assertThat(KnownWords.knownPercent(3, 5)).isZero();
        assertThat(KnownWords.knownPercent(0, 0)).isEqualTo(100);
    }
}
