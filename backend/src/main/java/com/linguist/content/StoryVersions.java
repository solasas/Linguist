package com.linguist.content;

import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.UUID;

import org.springframework.stereotype.Service;

import com.linguist.config.ResourceNotFoundException;
import com.linguist.content.FeedDtos.StoryVersion;
import com.linguist.content.FeedRepository.FeedRow;
import com.linguist.profile.CefrLevel;
import com.linguist.profile.ProfileService;
import com.linguist.vocab.KnownWords;

/** The same story from several sources (StoryGroups), from the easiest version for this learner to the hardest. */
@Service
class StoryVersions {

    /** This many new words weigh as much as one percent less known. */
    private static final double NEW_WORDS_PER_PERCENT = 20;

    private final StoryGroups groups;
    private final FeedRepository repository;
    private final ArticleViewRepository views;
    private final ProfileService profiles;
    private final KnownWords knownWords;
    private final FeedProperties properties;

    StoryVersions(StoryGroups groups, FeedRepository repository, ArticleViewRepository views, ProfileService profiles,
                  KnownWords knownWords, FeedProperties properties) {
        this.groups = groups;
        this.repository = repository;
        this.views = views;
        this.profiles = profiles;
        this.knownWords = knownWords;
        this.properties = properties;
    }

    /** All versions, this article included; empty when no other source has the story. */
    List<StoryVersion> versions(UUID userId, long articleId) {
        String lang = repository.language(articleId)
                .orElseThrow(() -> new ResourceNotFoundException("Article " + articleId + " not found"));
        List<Long> ids = groups.groups(lang).getOrDefault(articleId, List.of());
        if (ids.isEmpty()) {
            return List.of();
        }
        CefrLevel level = profiles.readingPreferences(userId, lang).level();
        Map<Long, KnownWords.Unknown> unknown =
                knownWords.unknown(userId, level != null ? level : FeedService.DEFAULT_LEVEL, ids);
        Set<Long> opened = views.opened(userId, ids);
        return repository.rows(ids).stream()
                .sorted(easiestFirst(unknown))
                .map(r -> new StoryVersion(r.id(), r.title(), r.source(), r.publishedAt(), r.cefrEstimate(),
                        FeedService.readingMinutes(r.words(), properties.readingWordsPerMinute()),
                        FeedService.knownPercent(r, unknown.get(r.id())), FeedService.newWords(unknown.get(r.id())),
                        opened.contains(r.id())))
                .toList();
    }

    /** By effort for this learner; then by the pipeline's difficulty (long sentences, rare words). */
    static Comparator<FeedRow> easiestFirst(Map<Long, KnownWords.Unknown> unknown) {
        return Comparator.comparingDouble((FeedRow r) -> effort(FeedService.knownPercent(r, unknown.get(r.id())),
                        FeedService.newWords(unknown.get(r.id()))))
                .thenComparingDouble(FeedRow::difficulty).thenComparingLong(FeedRow::id);
    }

    /**
     * How hard a version is: the percentage of its words that are new, plus how many new words there are to get
     * through, so a long live ticker is not "easier" than a short report because of one percent.
     */
    static double effort(int knownPercent, int newWords) {
        return 100 - knownPercent + newWords / NEW_WORDS_PER_PERCENT;
    }
}
