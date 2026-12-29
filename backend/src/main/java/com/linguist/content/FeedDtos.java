package com.linguist.content;

import java.time.Instant;
import java.util.List;

public final class FeedDtos {

    private FeedDtos() {}

    /** GET /api/feed. hasMore: another page exists. */
    public record FeedPage(List<FeedItem> items, int page, int limit, boolean hasMore) {}

    /**
     * teaser: the article's first sentence (shortened if very long), no model involved. topic: one of the interest
     * topics, matched with embeddings (null when unknown). knownPercent: share of the words the learner probably
     * knows (0–100); newWordCount: how many different words are probably new (see KnownWords). sources: how many
     * sources report this story (1 = only this one); the item is the easiest version the learner has not opened.
     * openedVersions: how many of them the learner has opened.
     */
    public record FeedItem(long id, String title, String source, Instant publishedAt, String cefrEstimate,
                           int readingMinutes, String teaser, String topic, int knownPercent, int newWordCount,
                           int sources, int openedVersions) {}

    /**
     * GET /api/articles/{id}/versions: the same story from different sources, easiest for the learner first, this
     * article included. Empty when no other source has it.
     */
    public record StoryVersionList(List<StoryVersion> versions) {}

    public record StoryVersion(long id, String title, String source, Instant publishedAt, String cefrEstimate,
                               int readingMinutes, int knownPercent, int newWordCount, boolean opened) {}
}
