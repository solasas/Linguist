package com.linguist.content;

import java.time.Duration;
import java.time.Instant;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.stream.Collectors;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;

import com.linguist.ai.ArticleSimilarity;

/**
 * Which articles report the same event: at most one per source, published within {@link #WINDOW} of each other.
 * Plain code over what the pipeline stored: average article vectors or, when one of the two has no vectors yet
 * (ENRICHED), shared telling words (WordOverlap).
 *
 * <p>A pair joins two groups when it is clearly the same event; every other pair across the groups must at least be
 * about the same subject, so a chain of related stories does not grow into one group. The limits were set on 13,000
 * real French and German pairs: from 0.80 pairs were the same event, below it other news on the same topic mixes in.
 */
@Service
class StoryGroups {

    static final double SAME_EVENT = 0.80;
    static final double SAME_SUBJECT = 0.72;
    static final double SAME_EVENT_WORDS = 0.20;
    static final double SAME_SUBJECT_WORDS = 0.12;
    static final Duration WINDOW = Duration.ofDays(3);

    private final JdbcTemplate jdbc;
    private final ArticleSimilarity similarity;
    private final FeedProperties properties;
    private final Map<String, Cached> cache = new ConcurrentHashMap<>();

    StoryGroups(JdbcTemplate jdbc, ArticleSimilarity similarity, FeedProperties properties) {
        this.jdbc = jdbc;
        this.similarity = similarity;
        this.properties = properties;
    }

    record Article(long id, long sourceId, Instant at) {}

    /** a &lt; b. sameEvent: strong enough to join two groups; otherwise only the same subject. */
    record Match(long a, long b, double score, boolean sameEvent) {}

    private record Key(long a, long b) {
        static Key of(long a, long b) {
            return a < b ? new Key(a, b) : new Key(b, a);
        }
    }

    /** The articles as they were when the groups were computed; the pipeline changes them a few times a day. */
    private record State(long articles, Instant newest, long embedded) {}

    private record Cached(State state, Map<Long, List<Long>> groups) {}

    /**
     * For each of the newest articles in lang that other sources report too: the ids of all versions, itself
     * included. Articles without another version are missing.
     */
    Map<Long, List<Long>> groups(String lang) {
        State now = jdbc.queryForObject("""
                SELECT count(*), coalesce(max(created_at), to_timestamp(0)), count(*) FILTER (WHERE status = 'READY')
                FROM content_items WHERE status IN ('ENRICHED', 'READY') AND original_lang = ?
                """, (rs, i) -> new State(rs.getLong(1), rs.getTimestamp(2).toInstant(), rs.getLong(3)), lang);
        return cache.compute(lang, (key, old) ->
                old != null && old.state().equals(now) ? old : new Cached(now, compute(lang))).groups();
    }

    private Map<Long, List<Long>> compute(String lang) {
        List<Article> articles = jdbc.query("""
                SELECT id, source_id, coalesce(published_at, created_at) AS at FROM content_items
                WHERE status IN ('ENRICHED', 'READY') AND original_lang = ?
                ORDER BY coalesce(published_at, created_at) DESC, id DESC LIMIT ?
                """, (rs, i) -> new Article(rs.getLong("id"), rs.getLong("source_id"), rs.getTimestamp("at").toInstant()),
                lang, properties.maxCandidates());
        Map<Long, Article> byId = articles.stream().collect(Collectors.toMap(Article::id, a -> a));

        List<Match> matches = new ArrayList<>();
        for (ArticleSimilarity.Pair p : similarity.pairs(lang, byId.keySet(), SAME_SUBJECT)) {
            if (comparable(byId.get(p.a()), byId.get(p.b()))) {
                matches.add(new Match(p.a(), p.b(), p.similarity(), p.similarity() >= SAME_EVENT));
            }
        }
        Set<Long> embedded = similarity.embedded(lang, byId.keySet());
        if (embedded.size() < articles.size()) {
            matches.addAll(wordMatches(articles, embedded));
        }
        return group(articles, matches);
    }

    /** Matches by shared words, for the pairs that vectors cannot compare. */
    private List<Match> wordMatches(List<Article> articles, Set<Long> embedded) {
        WordOverlap overlap = new WordOverlap(jdbc.query(
                "SELECT id, title, clean_text FROM content_items WHERE id = ANY (?)",
                (rs, i) -> new WordOverlap.Text(rs.getLong(1), rs.getString(2), rs.getString(3)),
                (Object) articles.stream().map(Article::id).toArray(Long[]::new)));
        List<Match> matches = new ArrayList<>();
        for (int i = 0; i < articles.size(); i++) {
            for (Article b : articles.subList(i + 1, articles.size())) {
                Article a = articles.get(i);
                if (!comparable(a, b) || (embedded.contains(a.id()) && embedded.contains(b.id()))) {
                    continue;
                }
                double score = overlap.between(a.id(), b.id());
                if (score >= SAME_SUBJECT_WORDS) {
                    matches.add(new Match(Math.min(a.id(), b.id()), Math.max(a.id(), b.id()), score,
                            score >= SAME_EVENT_WORDS));
                }
            }
        }
        return matches;
    }

    private static boolean comparable(Article a, Article b) {
        return a.sourceId() != b.sourceId() && Duration.between(a.at(), b.at()).abs().compareTo(WINDOW) <= 0;
    }

    /** Joins the closest pairs first; never two articles of one source, never articles on different subjects. */
    static Map<Long, List<Long>> group(List<Article> articles, List<Match> matches) {
        Set<Key> related = matches.stream().map(m -> Key.of(m.a(), m.b())).collect(Collectors.toSet());
        Map<Long, List<Article>> groups = new HashMap<>();
        articles.forEach(a -> groups.put(a.id(), List.of(a)));
        matches.stream().filter(Match::sameEvent)
                .sorted(Comparator.comparingDouble(Match::score).reversed()
                        .thenComparingLong(Match::a).thenComparingLong(Match::b))
                .forEach(m -> {
                    List<Article> left = groups.get(m.a());
                    List<Article> right = groups.get(m.b());
                    if (left == right || !left.stream().allMatch(a -> right.stream().allMatch(b ->
                            a.sourceId() != b.sourceId() && related.contains(Key.of(a.id(), b.id()))))) {
                        return;
                    }
                    List<Article> joined = new ArrayList<>(left);
                    joined.addAll(right);
                    joined.forEach(a -> groups.put(a.id(), joined));
                });
        Map<Long, List<Long>> result = new HashMap<>();
        groups.forEach((id, group) -> {
            if (group.size() > 1) {
                result.put(id, group.stream().map(Article::id).sorted().toList());
            }
        });
        return result;
    }
}
