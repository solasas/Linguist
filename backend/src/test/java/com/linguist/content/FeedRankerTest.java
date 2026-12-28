package com.linguist.content;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.within;

import java.time.Duration;
import java.time.Instant;
import java.util.List;
import java.util.Map;

import org.junit.jupiter.api.Test;

import com.linguist.content.FeedRanker.Candidate;
import com.linguist.content.FeedRanker.Ranked;
import com.linguist.profile.CefrLevel;

class FeedRankerTest {

    static final Instant NOW = Instant.parse("2026-11-27T12:00:00Z");
    static final FeedProperties PROPS = new FeedProperties(new FeedProperties.Weights(0.5, 0.3, 0.2, 0.3), 7,
            new FeedProperties.SimilarityRange(0.2, 0.5), 150, 500, 50);
    final FeedRanker ranker = new FeedRanker(PROPS);

    static Instant daysAgo(double days) {
        return NOW.minus(Duration.ofMillis((long) (days * 86_400_000)));
    }

    @Test
    void levelFitIsHighestAtTheLearnersLevelAndOneAbove() {
        assertThat(FeedRanker.levelFit(CefrLevel.B1, "B1")).isEqualTo(1.0);
        assertThat(FeedRanker.levelFit(CefrLevel.B1, "B2")).isEqualTo(1.0);
        assertThat(FeedRanker.levelFit(CefrLevel.B1, "A2")).isEqualTo(0.5);
        assertThat(FeedRanker.levelFit(CefrLevel.B1, "C1")).isEqualTo(-1.0);
        assertThat(FeedRanker.levelFit(CefrLevel.B1, "A1")).isEqualTo(-1.0);
        assertThat(FeedRanker.levelFit(CefrLevel.A1, "C2")).isEqualTo(-1.0);
        assertThat(FeedRanker.levelFit(CefrLevel.B1, null)).isEqualTo(0.5);
        assertThat(FeedRanker.levelFit(CefrLevel.B1, "X9")).isEqualTo(0.5);
    }

    @Test
    void recencyDecaysLinearlyOverSevenDays() {
        assertThat(ranker.recency(NOW, NOW)).isEqualTo(1.0);
        assertThat(ranker.recency(daysAgo(3.5), NOW)).isCloseTo(0.5, within(1e-9));
        assertThat(ranker.recency(daysAgo(7), NOW)).isEqualTo(0.0);
        assertThat(ranker.recency(daysAgo(30), NOW)).isEqualTo(0.0);
        assertThat(ranker.recency(NOW.plusSeconds(3600), NOW)).isEqualTo(1.0); // clock skew: not above 1
        assertThat(ranker.recency(null, NOW)).isEqualTo(0.0);
    }

    @Test
    void interestScalesSimilarityBetweenTheConfiguredBounds() {
        assertThat(ranker.interest(null)).isEqualTo(0.0);
        assertThat(ranker.interest(0.1)).isEqualTo(0.0);
        assertThat(ranker.interest(0.35)).isCloseTo(0.5, within(1e-9));
        assertThat(ranker.interest(0.9)).isEqualTo(1.0);
    }

    @Test
    void scoreIsTheWeightedSum() {
        Ranked r = ranker.score(new Candidate(1, "B2", daysAgo(3.5), 70), CefrLevel.B1, 0.35, NOW);
        assertThat(r.score()).isCloseTo(0.5 * 1.0 + 0.3 * 0.5 + 0.2 * 0.5, within(1e-9));
    }

    @Test
    void ofTwoSimilarStoriesTheOneWithMoreKnownWordsComesFirst() {
        assertThat(FeedRanker.known(60)).isZero();
        assertThat(FeedRanker.known(98)).isEqualTo(1.0);
        List<Ranked> ranked = ranker.rank(List.of(new Candidate(1, "B1", NOW, 78), new Candidate(2, "B1", NOW, 92)),
                CefrLevel.B1, Map.of(), NOW);
        assertThat(ranked.getFirst().candidate().id()).isEqualTo(2);
    }

    @Test
    void ranksByScoreAndAnArticleTwoLevelsAwayNeverBeatsOneInBand() {
        List<Candidate> candidates = List.of(
                new Candidate(1, "A1", NOW, 70),            // far below, fresh, perfect interest: -0.5+0.3+0.2 = 0
                new Candidate(2, "B1", daysAgo(10), 70),    // in band, old, no interest: 0.5
                new Candidate(3, "B2", daysAgo(1), 70),     // in band, recent: 0.5+0.171
                new Candidate(4, "B1", daysAgo(1), 70));    // in band, recent, interesting: 0.971
        List<Ranked> ranked = ranker.rank(candidates, CefrLevel.B1, Map.of(1L, 0.9, 4L, 0.6), NOW);
        assertThat(ranked).extracting(r -> r.candidate().id()).containsExactly(4L, 3L, 2L, 1L);
    }

    @Test
    void sameInputsGiveTheSameOrderAndTiesGoToNewerThenHigherId() {
        Instant t = daysAgo(2);
        List<Candidate> candidates = List.of(new Candidate(5, "B1", t, 70), new Candidate(9, "B1", t, 70),
                new Candidate(7, "B1", daysAgo(2.0001), 70), new Candidate(8, "B2", t, 70));
        List<Long> first = ranker.rank(candidates, CefrLevel.B1, Map.of(), NOW).stream()
                .map(r -> r.candidate().id()).toList();
        assertThat(first).containsExactly(9L, 8L, 5L, 7L);
        assertThat(ranker.rank(List.copyOf(candidates).reversed(), CefrLevel.B1, Map.of(), NOW).stream()
                .map(r -> r.candidate().id()).toList()).isEqualTo(first);
    }

    @Test
    void teaserIsTheFirstSentenceOnOneLineAndShortened() {
        assertThat(FeedService.teaser("  Die Bahn\n erhöht   die Preise. ")).isEqualTo("Die Bahn erhöht die Preise.");
        String longSentence = "Wort ".repeat(60).strip();
        String teaser = FeedService.teaser(longSentence);
        assertThat(teaser).hasSizeLessThanOrEqualTo(FeedService.MAX_TEASER_CHARS).endsWith("Wort…");
        assertThat(FeedService.teaser(null)).isEmpty();
    }

    @Test
    void readingMinutesRoundUpAndAreAtLeastOne() {
        assertThat(FeedService.readingMinutes(0, 150)).isEqualTo(1);
        assertThat(FeedService.readingMinutes(150, 150)).isEqualTo(1);
        assertThat(FeedService.readingMinutes(151, 150)).isEqualTo(2);
    }
}
