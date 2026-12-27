package com.linguist.reader;

import static org.assertj.core.api.Assertions.assertThat;

import org.junit.jupiter.api.Test;

class ReaderServiceTest {

    @Test
    void matchesWholeWordsIgnoringCase() {
        String sentence = "Die Bahn erhöht die Preise am Bahnhof.";
        assertThat(ReaderService.containsWord(sentence, "Preise")).isTrue();
        assertThat(ReaderService.containsWord(sentence, "preise")).isTrue();
        assertThat(ReaderService.containsWord(sentence, "erhöht")).isTrue();
        assertThat(ReaderService.containsWord(sentence, "Bahnhof")).isTrue();
        assertThat(ReaderService.containsWord(sentence, "Bah")).isFalse();
        assertThat(ReaderService.containsWord(sentence, "hof")).isFalse();
        assertThat(ReaderService.containsWord("L'État décide.", "État")).isTrue();
        assertThat(ReaderService.containsWord(sentence, "")).isFalse();
    }

    @Test
    void hindiVowelSignsArePartOfTheWord() {
        String sentence = "किसानों की योजनाएं हैं।";
        assertThat(ReaderService.containsWord(sentence, "किसानों")).isTrue();
        assertThat(ReaderService.containsWord(sentence, "हैं")).isTrue();
        assertThat(ReaderService.containsWord(sentence, "किसान")).isFalse();
    }
}
