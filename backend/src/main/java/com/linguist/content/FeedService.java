package com.linguist.content;

import java.time.Instant;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.UUID;
import java.util.function.Function;
import java.util.stream.Collectors;

import org.springframework.stereotype.Service;

import com.linguist.ai.InterestMatcher;
import com.linguist.ai.TopicClassifier;
import com.linguist.config.InvalidRequestException;
import com.linguist.config.LinguistProperties;
import com.linguist.content.FeedDtos.FeedItem;
import com.linguist.content.FeedDtos.FeedPage;
import com.linguist.content.FeedRanker.Candidate;
import com.linguist.content.FeedRanker.Ranked;
import com.linguist.content.FeedRepository.FeedRow;
import com.linguist.profile.CefrLevel;
import com.linguist.profile.ProfileService;
import com.linguist.vocab.KnownWords;

/** The personalized feed: loads candidates, gets interest similarities, ranks with FeedRanker, pages. */
@Service
public class FeedService {

    /** Level used when the learner does not study the language (same default as the reader). */
    static final CefrLevel DEFAULT_LEVEL = CefrLevel.B1;
    static final int MAX_TEASER_CHARS = 200;

    private final FeedRepository repository;
    private final FeedRanker ranker;
    private final InterestMatcher interests;
    private final ProfileService profiles;
    private final LinguistProperties languages;
    private final FeedProperties properties;
    private final TopicClassifier topics;
    private final KnownWords knownWords;
    private final StoryGroups stories;
    private final ArticleViewRepository views;

    FeedService(FeedRepository repository, FeedRanker ranker, InterestMatcher interests, ProfileService profiles,
                LinguistProperties languages, FeedProperties properties, TopicClassifier topics,
                KnownWords knownWords, StoryGroups stories, ArticleViewRepository views) {
        this.stories = stories;
        this.views = views;
        this.repository = repository;
        this.ranker = ranker;
        this.interests = interests;
        this.profiles = profiles;
        this.languages = languages;
        this.properties = properties;
        this.topics = topics;
        this.knownWords = knownWords;
    }

    public FeedPage feed(UUID userId, String lang, int limit, int page) {
        List<String> targets = languages.languages().target();
        if (lang == null || !targets.contains(lang)) {
            throw new InvalidRequestException("lang must be one of " + targets + ", got: " + lang);
        }
        if (limit < 1 || limit > properties.maxLimit()) {
            throw new InvalidRequestException("limit must be between 1 and " + properties.maxLimit());
        }
        if (page < 0) {
            throw new InvalidRequestException("page must be 0 or more");
        }

        CefrLevel level = profiles.readingPreferences(userId, lang).level();
        List<FeedRow> rows = repository.candidates(userId, lang, properties.maxCandidates());
        Map<Long, FeedRow> byId = rows.stream().collect(Collectors.toMap(FeedRow::id, Function.identity()));
        Map<Long, Double> similarities = profiles.interestVector(userId)
                .map(v -> interests.articleSimilarities(v.vector(), v.model(), lang, byId.keySet()))
                .orElse(Map.of());

        CefrLevel readingLevel = level != null ? level : DEFAULT_LEVEL;
        Map<Long, KnownWords.Unknown> unknown = knownWords.unknown(userId, readingLevel, byId.keySet());

        List<Ranked> ranked = ranker.rank(rows.stream()
                        .map(r -> new Candidate(r.id(), r.cefrEstimate(),
                                r.publishedAt() != null ? r.publishedAt() : r.createdAt(),
                                knownPercent(r, unknown.get(r.id()))))
                        .toList(),
                readingLevel, similarities, Instant.now());

        Map<Long, List<Long>> versions = stories.groups(lang);
        List<FeedRow> shown = onePerStory(ranked.stream().map(r -> byId.get(r.candidate().id())).toList(),
                versions, StoryVersions.easiestFirst(unknown));

        long from = (long) page * limit;
        List<FeedRow> pageRows = shown.stream().skip(from).limit(limit).toList();
        List<Long> ids = pageRows.stream().map(FeedRow::id).toList();
        Map<Long, String> topicById = topics.topics(lang, ids);
        Set<Long> opened = views.opened(userId, pageRows.stream()
                .flatMap(r -> versions.getOrDefault(r.id(), List.of()).stream()).toList());
        List<FeedItem> items = pageRows.stream()
                .map(row -> item(row, topicById.get(row.id()), unknown.get(row.id()),
                        versions.getOrDefault(row.id(), List.of(row.id())), opened)).toList();
        return new FeedPage(items, page, limit, from + limit < shown.size());
    }

    /**
     * Each story once, where its best-ranked version stands, as the easiest version: the learner starts there and
     * moves up to the harder ones from the reader. rows: unopened articles, best first.
     */
    static List<FeedRow> onePerStory(List<FeedRow> rows, Map<Long, List<Long>> versions,
                                     Comparator<FeedRow> easiestFirst) {
        Map<Long, FeedRow> byId = rows.stream().collect(Collectors.toMap(FeedRow::id, Function.identity()));
        Set<Long> done = new HashSet<>();
        List<FeedRow> result = new ArrayList<>();
        for (FeedRow row : rows) {
            if (done.contains(row.id())) {
                continue;
            }
            List<Long> story = versions.getOrDefault(row.id(), List.of(row.id()));
            done.addAll(story);
            result.add(story.stream().map(byId::get).filter(Objects::nonNull).min(easiestFirst).orElse(row));
        }
        return result;
    }

    private FeedItem item(FeedRow row, String topic, KnownWords.Unknown unknown, List<Long> versions,
                          Set<Long> opened) {
        return new FeedItem(row.id(), row.title(), row.source(), row.publishedAt(), row.cefrEstimate(),
                readingMinutes(row.words(), properties.readingWordsPerMinute()), teaser(row.firstSentence()), topic,
                knownPercent(row, unknown), newWords(unknown),
                versions.size(), (int) versions.stream().filter(opened::contains).count());
    }

    static int knownPercent(FeedRow row, KnownWords.Unknown unknown) {
        return KnownWords.knownPercent(row.words(), unknown == null ? 0 : unknown.occurrences());
    }

    static int newWords(KnownWords.Unknown unknown) {
        return unknown == null ? 0 : unknown.distinctWords();
    }

    /** The same estimate the feed shows, for an article opened in the reader. */
    public int readingMinutes(long articleId) {
        int words = repository.rows(List.of(articleId)).stream().mapToInt(FeedRow::words).findFirst().orElse(0);
        return readingMinutes(words, properties.readingWordsPerMinute());
    }

    static int readingMinutes(int words, int wordsPerMinute) {
        return Math.max(1, (int) Math.ceil(words / (double) wordsPerMinute));
    }

    /** The first sentence on one line; cut at a word boundary with "…" if longer than MAX_TEASER_CHARS. */
    static String teaser(String firstSentence) {
        if (firstSentence == null) {
            return "";
        }
        String line = firstSentence.strip().replaceAll("\\s+", " ");
        if (line.length() <= MAX_TEASER_CHARS) {
            return line;
        }
        int cut = line.lastIndexOf(' ', MAX_TEASER_CHARS - 1);
        return line.substring(0, cut > 0 ? cut : MAX_TEASER_CHARS - 1).stripTrailing() + "…";
    }
}
