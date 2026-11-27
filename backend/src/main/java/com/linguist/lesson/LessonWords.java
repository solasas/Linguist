package com.linguist.lesson;

import java.util.ArrayList;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import com.linguist.profile.CefrLevel;

/**
 * Picks the words a lesson may teach, in plain code from wordfreq ranks: words of the learner's level and the
 * level above come first (most frequent first); easier and rarer words only fill up the list.
 */
public final class LessonWords {

    public static final int MAX_CANDIDATES = 15;
    /** Rough upper frequency rank of the words a learner knows at each level; C2 = everything. */
    static final Map<CefrLevel, Integer> MAX_RANK = Map.of(
            CefrLevel.A1, 1_000, CefrLevel.A2, 2_000, CefrLevel.B1, 4_000,
            CefrLevel.B2, 8_000, CefrLevel.C1, 16_000, CefrLevel.C2, Integer.MAX_VALUE);
    static final int UNRANKED = 100_000;

    private LessonWords() {}

    public record Word(String lemma, String pos, String surfaceForm, Integer frequencyRank) {}

    public static List<Word> pick(List<Word> articleWords, CefrLevel level, int max) {
        int low = level == CefrLevel.A1 ? 0 : MAX_RANK.get(CefrLevel.values()[level.ordinal() - 1]);
        int high = level == CefrLevel.C2 ? Integer.MAX_VALUE : MAX_RANK.get(CefrLevel.values()[level.ordinal() + 1]);

        Map<String, Word> unique = new LinkedHashMap<>();
        for (Word w : articleWords) {
            unique.putIfAbsent(w.lemma() + "|" + w.pos(), w);
        }
        List<Word> words = new ArrayList<>(unique.values());
        words.sort(Comparator.comparingLong((Word w) -> distance(rank(w), low, high)).thenComparingInt(LessonWords::rank));
        return List.copyOf(words.subList(0, Math.min(max, words.size())));
    }

    static int rank(Word w) {
        return w.frequencyRank() == null ? UNRANKED : w.frequencyRank();
    }

    /** 0 inside (low, high]; otherwise how far outside. */
    static long distance(int rank, int low, int high) {
        if (rank > low && rank <= high) return 0;
        return rank <= low ? (long) low - rank + 1 : (long) rank - high;
    }
}
