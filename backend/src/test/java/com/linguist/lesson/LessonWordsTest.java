package com.linguist.lesson;

import static org.assertj.core.api.Assertions.assertThat;

import java.util.ArrayList;
import java.util.List;

import org.junit.jupiter.api.Test;

import com.linguist.lesson.LessonWords.Word;
import com.linguist.profile.CefrLevel;

class LessonWordsTest {

    static Word w(String lemma, Integer rank) {
        return new Word(lemma, "NOUN", lemma, rank);
    }

    static final List<Word> ARTICLE = List.of(w("haus", 150), w("preis", 900), w("kunde", 2_500),
            w("verband", 5_000), w("entscheidung", 3_100), w("nahverkehr", 12_000), w("tarifreform", null));

    static List<String> lemmas(List<Word> words) {
        return words.stream().map(Word::lemma).toList();
    }

    @Test
    void b1LearnersGetB1AndB2WordsFirstMostFrequentFirst() {
        // B1 window = ranks 2,001-8,000 (above A2, up to B2)
        assertThat(lemmas(LessonWords.pick(ARTICLE, CefrLevel.B1, 3))).containsExactly("kunde", "entscheidung", "verband");
    }

    @Test
    void easierAndRarerWordsOnlyFillUpClosestFirst() {
        assertThat(lemmas(LessonWords.pick(ARTICLE, CefrLevel.B1, 7)))
                .containsExactly("kunde", "entscheidung", "verband", "preis", "haus", "nahverkehr", "tarifreform");
    }

    @Test
    void a1StartsWithTheMostFrequentWordsAndC2PrefersRareOnes() {
        assertThat(lemmas(LessonWords.pick(ARTICLE, CefrLevel.A1, 2))).containsExactly("haus", "preis");
        assertThat(LessonWords.pick(ARTICLE, CefrLevel.C2, 2)).extracting(Word::lemma).containsExactly("tarifreform", "nahverkehr");
    }

    @Test
    void returnsAtMostFifteenUniqueWords() {
        List<Word> many = new ArrayList<>();
        for (int i = 0; i < 40; i++) {
            many.add(w("wort" + i, 3_000 + i));
            many.add(w("wort" + i, 3_000 + i)); // same lemma + POS twice
        }
        List<Word> picked = LessonWords.pick(many, CefrLevel.B1, LessonWords.MAX_CANDIDATES);
        assertThat(picked).hasSize(15).doesNotHaveDuplicates();
        assertThat(LessonWords.pick(List.of(), CefrLevel.B1, 15)).isEmpty();
    }
}
