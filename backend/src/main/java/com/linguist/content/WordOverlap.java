package com.linguist.content;

import java.text.Normalizer;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * How many telling words two articles share, 0..1: the cosine of their word counts, where a word counts more the
 * fewer articles use it (tf-idf), and title words count three times. Names and places weigh most, which is what two
 * reports of one event have in common. Stands in for embeddings while an article has none (see StoryGroups).
 */
final class WordOverlap {

    /** The start of a news article says what happened; the rest is background. */
    private static final int MAX_CHARS = 3000;
    private static final int TITLE_WEIGHT = 3;
    private static final int MIN_WORD_CHARS = 3;
    private static final Pattern WORD = Pattern.compile("[\\p{L}\\p{M}]+");
    private static final String NUKTA = "\u093C"; // Hindi sources write the dot inconsistently (शेख़ / शेख)

    record Text(long id, String title, String body) {}

    private final Map<Long, Map<String, Double>> weights = new HashMap<>();

    WordOverlap(List<Text> articles) {
        Map<Long, Map<String, Integer>> counts = new HashMap<>();
        Map<String, Integer> articlesWith = new HashMap<>();
        for (Text article : articles) {
            Map<String, Integer> words = new HashMap<>();
            count(words, article.title(), TITLE_WEIGHT);
            count(words, article.body().substring(0, Math.min(MAX_CHARS, article.body().length())), 1);
            counts.put(article.id(), words);
            words.keySet().forEach(w -> articlesWith.merge(w, 1, Integer::sum));
        }
        counts.forEach((id, words) -> {
            Map<String, Double> weighted = new HashMap<>();
            words.forEach((word, n) -> weighted.put(word,
                    (1 + Math.log(n)) * Math.log((articles.size() + 1.0) / articlesWith.get(word))));
            double length = Math.sqrt(weighted.values().stream().mapToDouble(v -> v * v).sum());
            weighted.replaceAll((word, v) -> length == 0 ? 0 : v / length);
            weights.put(id, weighted);
        });
    }

    double between(long a, long b) {
        Map<String, Double> other = weights.getOrDefault(b, Map.of());
        return weights.getOrDefault(a, Map.of()).entrySet().stream()
                .mapToDouble(e -> e.getValue() * other.getOrDefault(e.getKey(), 0.0)).sum();
    }

    private static void count(Map<String, Integer> words, String text, int weight) {
        String plain = Normalizer.normalize(
                Normalizer.normalize(text, Normalizer.Form.NFD).replace(NUKTA, ""), Normalizer.Form.NFC);
        Matcher m = WORD.matcher(plain);
        while (m.find()) {
            if (m.end() - m.start() >= MIN_WORD_CHARS) {
                words.merge(m.group().toLowerCase(Locale.ROOT), weight, Integer::sum);
            }
        }
    }
}
