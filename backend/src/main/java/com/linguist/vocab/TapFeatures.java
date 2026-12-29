package com.linguist.vocab;

import java.util.List;

import com.linguist.profile.CefrLevel;

/**
 * What the tap model looks at for one word, in plain code. /pipeline trains on the same numbers (pipeline/taps.py):
 * both sides are tested against pipeline/tests/fixtures/tap_features.json, so change them together.
 */
final class TapFeatures {

    /** The model's inputs, in the order of {@link #of}. */
    static final List<String> NAMES = List.of("beyond_level", "rank_gap", "length", "verb", "adjective", "adverb",
            "unknown_pos", "learner_rate", "crowd_rate", "own_taps", "own_ignored", "saved");

    /** Stands in for words outside the frequency list, which ends at rank 50,000. */
    static final int UNRANKED = 100_000;
    /** How many words with the average tap rate a learner, and a word, start with; keeps small counts from deciding. */
    static final double LEARNER_PRIOR = 50;
    static final double CROWD_PRIOR = 5;

    /**
     * shown / tapped count articles before this one in which a word was seen / looked up: learner* over all words of
     * this learner in the language, crowd* this word by other learners, own* this word by this learner.
     */
    record Word(Integer frequencyRank, int length, String pos, int learnerShown, int learnerTapped, int crowdShown,
                int crowdTapped, int ownShown, int ownTapped, boolean saved) {}

    private TapFeatures() {}

    static double[] of(Word w, CefrLevel level, double baseRate) {
        int known = KnownWords.maxKnownRank(level);
        int rank = w.frequencyRank() == null ? UNRANKED : w.frequencyRank();
        return new double[] {
                rank > known ? 1 : 0,
                Math.log(rank) - Math.log(known),
                Math.min(w.length(), 20) / 10.0,
                w.pos().equals("VERB") ? 1 : 0,
                w.pos().equals("ADJ") ? 1 : 0,
                w.pos().equals("ADV") ? 1 : 0,
                w.pos().equals("X") ? 1 : 0,
                relativeRate(w.learnerTapped(), w.learnerShown(), LEARNER_PRIOR, baseRate),
                relativeRate(w.crowdTapped(), w.crowdShown(), CROWD_PRIOR, baseRate),
                Math.log1p(w.ownTapped()),
                Math.log1p(Math.max(0, w.ownShown() - w.ownTapped())),
                w.saved() ? 1 : 0};
    }

    /** How far a tap rate is above (+) or below (−) the average, in log-odds; 0 without history. */
    private static double relativeRate(int tapped, int shown, double prior, double baseRate) {
        double rate = (tapped + prior * baseRate) / (Math.max(shown, tapped) + prior);
        return logit(Math.min(rate, 0.999)) - logit(baseRate);
    }

    private static double logit(double p) {
        return Math.log(p / (1 - p));
    }
}
