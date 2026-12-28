package com.linguist.content;

import java.time.Duration;
import java.time.Instant;
import java.util.Comparator;
import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Component;

import com.linguist.profile.CefrLevel;

/**
 * Deterministic feed score (plain code, no model): the same inputs always give the same order.
 *
 * score = weights.levelFit * levelFit + weights.interest * interest + weights.recency * recency
 *         + weights.known * known
 * <ul>
 *   <li>levelFit: 1 when the article is at the learner's level or one above, 0.5 one below,
 *       -1 (a penalty) two or more levels away, 0.5 if the article has no estimate;</li>
 *   <li>interest: the article's best chunk similarity to the learner's interests, scaled to 0..1
 *       (0 when there is no interest vector or no match);</li>
 *   <li>recency: 1 at publication, falling linearly to 0 after recencyDays;</li>
 *   <li>known: 0 when the learner knows 70% of the words or fewer, 1 at 95%: such stories need little rewriting.</li>
 * </ul>
 * Ties: newer first, then higher id.
 */
@Component
public class FeedRanker {

    static final double IN_BAND = 1.0;
    static final double ONE_BELOW = 0.5;
    static final double UNKNOWN = 0.5;
    static final double FAR = -1.0;

    private final FeedProperties properties;

    public FeedRanker(FeedProperties properties) {
        this.properties = properties;
    }

    /** cefrEstimate may be null; publishedAt is the publication (or ingestion) time used for recency. */
    public record Candidate(long id, String cefrEstimate, Instant publishedAt, int knownPercent) {}

    public record Ranked(Candidate candidate, double score, double levelFit, double interest, double recency) {}

    public List<Ranked> rank(List<Candidate> candidates, CefrLevel learnerLevel,
                             Map<Long, Double> similarities, Instant now) {
        return candidates.stream()
                .map(c -> score(c, learnerLevel, similarities.get(c.id()), now))
                .sorted(Comparator.comparingDouble(Ranked::score).reversed()
                        .thenComparing(r -> r.candidate().publishedAt(), Comparator.nullsLast(Comparator.reverseOrder()))
                        .thenComparing(r -> r.candidate().id(), Comparator.reverseOrder()))
                .toList();
    }

    Ranked score(Candidate c, CefrLevel learnerLevel, Double similarity, Instant now) {
        FeedProperties.Weights w = properties.weights();
        double fit = levelFit(learnerLevel, c.cefrEstimate());
        double interest = interest(similarity);
        double recency = recency(c.publishedAt(), now);
        double score = w.levelFit() * fit + w.interest() * interest + w.recency() * recency
                + w.known() * known(c.knownPercent());
        return new Ranked(c, score, fit, interest, recency);
    }

    static double levelFit(CefrLevel learner, String articleCefr) {
        CefrLevel article;
        try {
            article = articleCefr == null ? null : CefrLevel.valueOf(articleCefr);
        } catch (IllegalArgumentException ex) {
            article = null;
        }
        if (article == null) {
            return UNKNOWN;
        }
        int steps = article.ordinal() - learner.ordinal();
        if (steps == 0 || steps == 1) return IN_BAND;
        if (steps == -1) return ONE_BELOW;
        return FAR;
    }

    static double known(int percent) {
        return clamp((percent - 70) / 25.0);
    }

    double interest(Double similarity) {
        if (similarity == null) {
            return 0.0;
        }
        FeedProperties.SimilarityRange range = properties.interestSimilarity();
        return clamp((similarity - range.low()) / (range.high() - range.low()));
    }

    double recency(Instant publishedAt, Instant now) {
        if (publishedAt == null) {
            return 0.0;
        }
        double ageDays = Duration.between(publishedAt, now).toMillis() / 86_400_000.0;
        return clamp(1.0 - ageDays / properties.recencyDays());
    }

    private static double clamp(double value) {
        return Math.min(Math.max(value, 0.0), 1.0);
    }
}
