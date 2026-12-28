package com.linguist.vocab;

import java.time.Duration;
import java.time.Instant;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.UUID;
import java.util.concurrent.ConcurrentHashMap;
import java.util.regex.MatchResult;
import java.util.regex.Pattern;

import org.springframework.jdbc.core.namedparam.MapSqlParameterSource;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;
import org.springframework.stereotype.Service;

import com.linguist.profile.CefrLevel;
import com.linguist.vocab.KnownWords.Span;

/**
 * Words probably new to a learner in text the pipeline has not analysed (rewritten sentences). No NLP here: a word is
 * looked up among the word forms and lemmas the pipeline has stored for the language. A form it never stored is a
 * function word or name if the news uses it often, and otherwise counts as new.
 */
@Service
public class NewWordFinder {

    static final int COMMON_SENTENCES = 5;
    private static final int CORPUS_SENTENCES = 20_000;
    private static final Duration CORPUS_AGE = Duration.ofHours(6);
    private static final Pattern WORD = Pattern.compile("[\\p{L}\\p{M}]+");

    private final NamedParameterJdbcTemplate jdbc;
    private final Map<String, Corpus> corpora = new ConcurrentHashMap<>();

    public NewWordFinder(NamedParameterJdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    private record Corpus(Set<String> commonWords, Instant loadedAt) {}

    /** knownHere / newHere: lower-case words already judged by the pipeline in the original article. */
    public Map<Long, List<Span>> find(UUID userId, CefrLevel level, String language, Map<Long, String> texts,
                                      Set<String> knownHere, Set<String> newHere) {
        Set<String> words = new HashSet<>();
        texts.values().forEach(t -> WORD.matcher(t).results().forEach(m -> words.add(lower(m.group()))));
        words.removeAll(knownHere);
        words.removeAll(newHere);
        Map<String, Boolean> stored = stored(userId, level, language, words);
        Set<String> common = words.stream().allMatch(stored::containsKey) ? Set.of() : commonWords(language);

        Map<Long, List<Span>> result = new HashMap<>();
        texts.forEach((id, text) -> {
            List<Span> spans = new ArrayList<>();
            for (MatchResult m : WORD.matcher(text).results().toList()) {
                String word = lower(m.group());
                boolean known = knownHere.contains(word)
                        || !newHere.contains(word) && stored.getOrDefault(word, common.contains(word));
                if (!known && !looksLikeName(language, text, m)) {
                    spans.add(new Span(m.start(), m.end()));
                }
            }
            result.put(id, spans);
        });
        return result;
    }

    /** Lower-case words of text. */
    public static Set<String> words(String text) {
        Set<String> words = new HashSet<>();
        WORD.matcher(text).results().forEach(m -> words.add(lower(m.group())));
        return words;
    }

    /** A capital inside a sentence means a name, except in German, where every noun has one. */
    static boolean looksLikeName(String language, String text, MatchResult word) {
        if (language.equals("de") || !Character.isUpperCase(text.codePointAt(word.start()))) {
            return false;
        }
        String before = text.substring(0, word.start()).stripTrailing();
        return !before.isEmpty() && ".!?:«»\"“”".indexOf(before.charAt(before.length() - 1)) < 0;
    }

    /** Word → known, for words that are a stored form or lemma; known when any reading of it is. */
    private Map<String, Boolean> stored(UUID userId, CefrLevel level, String language, Collection<String> words) {
        Map<String, Boolean> result = new HashMap<>();
        if (words.isEmpty()) {
            return result;
        }
        MapSqlParameterSource params = KnownWords.params(userId, level).addValue("lang", language).addValue("words", words);
        jdbc.query("""
                WITH forms AS (
                    SELECT DISTINCT lower(cv.surface_form) AS word, cv.vocabulary_item_id AS item
                    FROM content_vocabulary cv WHERE lower(cv.surface_form) IN (:words)
                    UNION SELECT lemma, id FROM vocabulary_items WHERE lang = :lang AND lemma IN (:words))
                SELECT f.word, bool_or""" + KnownWords.KNOWN + """
                 AS known FROM forms f JOIN vocabulary_items vi ON vi.id = f.item
                WHERE vi.lang = :lang GROUP BY f.word
                """, params, rs -> {
                    result.put(rs.getString("word"), rs.getBoolean("known"));
                });
        return result;
    }

    /** Words in at least COMMON_SENTENCES of the newest stored sentences; kept in memory for some hours. */
    private Set<String> commonWords(String language) {
        Corpus corpus = corpora.get(language);
        if (corpus == null || corpus.loadedAt().isBefore(Instant.now().minus(CORPUS_AGE))) {
            Map<String, Integer> counts = new HashMap<>();
            jdbc.query("""
                    SELECT s.text FROM content_sentences s JOIN content_items c ON c.id = s.content_item_id
                    WHERE c.original_lang = :lang ORDER BY s.id DESC LIMIT :max
                    """, new MapSqlParameterSource("lang", language).addValue("max", CORPUS_SENTENCES),
                    rs -> { words(rs.getString(1)).forEach(w -> counts.merge(w, 1, Integer::sum)); });
            counts.values().removeIf(n -> n < COMMON_SENTENCES);
            corpus = new Corpus(Set.copyOf(counts.keySet()), Instant.now());
            corpora.put(language, corpus);
        }
        return corpus.commonWords();
    }

    private static String lower(String word) {
        return word.toLowerCase(Locale.ROOT);
    }
}
