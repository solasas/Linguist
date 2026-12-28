package com.linguist.content;

import jakarta.validation.Valid;
import jakarta.validation.constraints.AssertTrue;
import jakarta.validation.constraints.DecimalMax;
import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
import jakarta.validation.constraints.PositiveOrZero;

import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.validation.annotation.Validated;

/**
 * Feed ranking settings (linguist.feed.* in application.properties), checked at startup.
 *
 * @param weights               how much each signal counts in FeedRanker's score
 * @param recencyDays           an article's recency falls linearly from 1 (just published) to 0 at this age
 * @param interestSimilarity    cosine similarities mapped to interest 0 (at or below low) .. 1 (at or above high)
 * @param readingWordsPerMinute for readingMinutes (learners read slower than natives)
 * @param maxCandidates         newest unread articles that are scored per request
 * @param maxLimit              largest page size a client may ask for
 */
@Validated
@ConfigurationProperties(prefix = "linguist.feed")
public record FeedProperties(
        @NotNull @Valid Weights weights,
        @Positive double recencyDays,
        @NotNull @Valid SimilarityRange interestSimilarity,
        @Positive int readingWordsPerMinute,
        @Positive int maxCandidates,
        @Positive int maxLimit) {

    public record Weights(@PositiveOrZero double levelFit, @PositiveOrZero double interest,
                          @PositiveOrZero double recency, @PositiveOrZero double known) {}

    public record SimilarityRange(@DecimalMin("-1") @DecimalMax("1") double low,
                                  @DecimalMin("-1") @DecimalMax("1") double high) {
        @AssertTrue(message = "interest-similarity.high must be greater than low")
        public boolean isOrdered() {
            return high > low;
        }
    }
}
