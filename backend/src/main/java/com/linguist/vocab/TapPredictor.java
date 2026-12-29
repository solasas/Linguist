package com.linguist.vocab;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.UUID;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.jdbc.core.namedparam.MapSqlParameterSource;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;
import org.springframework.stereotype.Service;

import tools.jackson.core.type.TypeReference;
import tools.jackson.databind.json.JsonMapper;

import com.linguist.profile.CefrLevel;

/**
 * Which words of an article a learner will probably look up, by the active model in tap_models (trained and tested by
 * `linguist-pipeline train-taps`). Plain arithmetic, no AI call. Without an active model the caller uses KnownWords.
 */
@Service
public class TapPredictor {

    private static final Logger log = LoggerFactory.getLogger(TapPredictor.class);

    private final NamedParameterJdbcTemplate jdbc;
    private final JsonMapper json;

    public TapPredictor(NamedParameterJdbcTemplate jdbc, JsonMapper json) {
        this.jdbc = jdbc;
        this.json = json;
    }

    /** A word the learner will probably look up. chance: 0–1. */
    public record LikelyTap(long sentenceId, KnownWords.Span span, double chance) {}

    record Model(double baseRate, double threshold, Map<String, Double> weights) {

        double chance(double[] features) {
            double sum = weights.get("bias");
            for (int i = 0; i < features.length; i++) {
                sum += weights.get(TapFeatures.NAMES.get(i)) * features[i];
            }
            return 1 / (1 + Math.exp(-sum));
        }
    }

    /**
     * Every occurrence of the words at or above the model's threshold, in text order per sentence. Empty when no model
     * is active. Words the learner has learned are never included.
     */
    public Optional<List<LikelyTap>> predict(UUID userId, CefrLevel level, String language, long articleId) {
        return activeModel().map(model -> {
            Map<Long, Double> chances = chances(model, userId, level, language, articleId);
            List<LikelyTap> likely = new ArrayList<>();
            jdbc.query("""
                    SELECT sentence_id, vocabulary_item_id, char_start, char_end FROM content_vocabulary
                    WHERE content_item_id = :articleId ORDER BY sentence_id, char_start
                    """, Map.of("articleId", articleId), rs -> {
                double chance = chances.getOrDefault(rs.getLong("vocabulary_item_id"), 0.0);
                if (chance >= model.threshold()) {
                    likely.add(new LikelyTap(rs.getLong("sentence_id"),
                            new KnownWords.Span(rs.getInt("char_start"), rs.getInt("char_end")), chance));
                }
            });
            return likely;
        });
    }

    private Optional<Model> activeModel() {
        return jdbc.query("SELECT id, base_rate, threshold, weights FROM tap_models WHERE active", rs -> {
            if (!rs.next()) {
                return Optional.empty();
            }
            Map<String, Double> weights = json.readValue(rs.getString("weights"), new TypeReference<>() {});
            var expected = new HashSet<>(TapFeatures.NAMES);
            expected.add("bias");
            if (!weights.keySet().equals(expected)) { // trained by another version of the pipeline
                log.warn("Tap model {} has other inputs than this backend; using the rule instead", rs.getLong("id"));
                return Optional.empty();
            }
            return Optional.of(new Model(rs.getDouble("base_rate"), rs.getDouble("threshold"), weights));
        });
    }

    /** Vocabulary item → chance, without learned words. This article's own taps are left out, as in training. */
    private Map<Long, Double> chances(Model model, UUID userId, CefrLevel level, String language, long articleId) {
        MapSqlParameterSource params = KnownWords.params(userId, level)
                .addValue("articleId", articleId).addValue("lang", language);
        int[] learner = jdbc.queryForObject("""
                SELECT (SELECT count(*) FROM (
                          SELECT DISTINCT ss.content_item_id, cv.vocabulary_item_id
                          FROM sentences_seen ss JOIN content_vocabulary cv ON cv.sentence_id = ss.sentence_id
                          JOIN content_items ci ON ci.id = ss.content_item_id
                          WHERE ss.user_id = :userId AND ss.content_item_id <> :articleId
                            AND ci.original_lang = :lang) s) AS shown,
                       (SELECT count(*) FROM (
                          SELECT DISTINCT wt.content_item_id, wt.vocabulary_item_id
                          FROM word_taps wt JOIN content_items ci ON ci.id = wt.content_item_id
                          WHERE wt.user_id = :userId AND wt.content_item_id <> :articleId
                            AND ci.original_lang = :lang) t) AS tapped
                """, params, (rs, i) -> new int[] {rs.getInt("shown"), rs.getInt("tapped")});

        Map<Long, Double> chances = new HashMap<>();
        jdbc.query("""
                WITH words AS (
                    SELECT DISTINCT vi.id, vi.pos, vi.frequency_rank, char_length(vi.lemma) AS length
                    FROM content_vocabulary cv JOIN vocabulary_items vi ON vi.id = cv.vocabulary_item_id
                    WHERE cv.content_item_id = :articleId
                ), shown AS (
                    SELECT item, count(*) FILTER (WHERE user_id = :userId) AS own,
                           count(*) FILTER (WHERE user_id <> :userId) AS crowd
                    FROM (SELECT DISTINCT cv.vocabulary_item_id AS item, ss.user_id, ss.content_item_id
                          FROM words w JOIN content_vocabulary cv ON cv.vocabulary_item_id = w.id
                          JOIN sentences_seen ss ON ss.sentence_id = cv.sentence_id
                          WHERE ss.content_item_id <> :articleId) s
                    GROUP BY item
                ), tapped AS (
                    SELECT item, count(*) FILTER (WHERE user_id = :userId) AS own,
                           count(*) FILTER (WHERE user_id <> :userId) AS crowd
                    FROM (SELECT DISTINCT wt.vocabulary_item_id AS item, wt.user_id, wt.content_item_id
                          FROM words w JOIN word_taps wt ON wt.vocabulary_item_id = w.id
                          WHERE wt.content_item_id <> :articleId) t
                    GROUP BY item
                )
                SELECT w.*, coalesce(s.own, 0) AS own_shown, coalesce(s.crowd, 0) AS crowd_shown,
                       coalesce(t.own, 0) AS own_tapped, coalesce(t.crowd, 0) AS crowd_tapped,
                       vp.id IS NOT NULL AS saved, coalesce(vp.interval_days >= :learnedDays, false) AS learned
                FROM words w LEFT JOIN shown s ON s.item = w.id LEFT JOIN tapped t ON t.item = w.id
                LEFT JOIN vocabulary_progress vp ON vp.vocabulary_item_id = w.id AND vp.user_id = :userId
                """, params, rs -> {
            if (!rs.getBoolean("learned")) {
                var word = new TapFeatures.Word(rs.getObject("frequency_rank", Integer.class), rs.getInt("length"),
                        rs.getString("pos"), learner[0], learner[1], rs.getInt("crowd_shown"),
                        rs.getInt("crowd_tapped"), rs.getInt("own_shown"), rs.getInt("own_tapped"),
                        rs.getBoolean("saved"));
                chances.put(rs.getLong("id"), model.chance(TapFeatures.of(word, level, model.baseRate())));
            }
        });
        return chances;
    }
}
