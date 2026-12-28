package com.linguist.ai;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.HexFormat;
import java.util.Map;
import java.util.TreeMap;
import java.util.concurrent.atomic.AtomicLong;
import java.util.function.Supplier;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.jdbc.core.JdbcTemplate;

import io.micrometer.core.instrument.Gauge;
import io.micrometer.core.instrument.MeterRegistry;
import org.springframework.stereotype.Service;

import tools.jackson.core.JacksonException;
import tools.jackson.databind.json.JsonMapper;

/**
 * Stores generated answers in llm_cache so the same request is answered from the database. Hits and misses are
 * counted in Micrometer ({@link #CACHE_METRIC}, {@link #HIT_RATIO_METRIC}).
 */
@Service
public class LlmCacheService {

    private static final Logger log = LoggerFactory.getLogger(LlmCacheService.class);

    /** Counter: every AI operation, tagged operation=… and result=hit|miss|uncacheable. */
    public static final String CACHE_METRIC = "linguist.ai.cache";
    /** Gauge: hits / (hits + misses) since start, over all cacheable operations. */
    public static final String HIT_RATIO_METRIC = "linguist.ai.cache.hit.ratio";

    private final JdbcTemplate jdbc;
    private final JsonMapper json;
    private final MeterRegistry meters;
    private final AtomicLong hits = new AtomicLong();
    private final AtomicLong misses = new AtomicLong();

    public LlmCacheService(JdbcTemplate jdbc, JsonMapper json, MeterRegistry meters) {
        this.jdbc = jdbc;
        this.json = json;
        this.meters = meters;
        Gauge.builder(HIT_RATIO_METRIC, this, LlmCacheService::hitRatio)
                .description("Share of cacheable AI operations answered from llm_cache").register(meters);
    }

    double hitRatio() {
        long h = hits.get();
        long total = h + misses.get();
        return total == 0 ? 0.0 : (double) h / total;
    }

    /** For operations that must not be cached (they depend on a conversation or a learner's own data). */
    public void recordUncacheable(String operation) {
        count(operation, "uncacheable");
    }

    private void count(String operation, String result) {
        meters.counter(CACHE_METRIC, "operation", operation, "result", result).increment();
    }

    /** SHA-256 (hex) of the operation and its inputs; input order does not matter. */
    public String key(String operation, Map<String, ?> inputs) {
        String canonical = json.writeValueAsString(Map.of("operation", operation, "inputs", new TreeMap<>(inputs)));
        return sha256(canonical);
    }

    /** Returns the cached value, or calls compute once and stores its result with the model name. */
    public <T> T getOrCompute(String key, String operation, String model, Class<T> type, Supplier<T> compute) {
        T cached = read(key, type);
        if (cached != null) {
            hits.incrementAndGet();
            count(operation, "hit");
            return cached;
        }
        misses.incrementAndGet();
        count(operation, "miss");
        T value = compute.get();
        store(key, operation, model, value);
        return value;
    }

    /** Counts lookups made with {@link #findAll} by a caller that then generates the missing answers itself. */
    public void recordLookups(String operation, int hit, int missed) {
        hits.addAndGet(hit);
        misses.addAndGet(missed);
        meters.counter(CACHE_METRIC, "operation", operation, "result", "hit").increment(hit);
        meters.counter(CACHE_METRIC, "operation", operation, "result", "miss").increment(missed);
    }

    public void store(String key, String operation, String model, Object value) {
        jdbc.update("""
                INSERT INTO llm_cache (cache_key, operation, value, model) VALUES (?, ?, CAST(? AS jsonb), ?)
                ON CONFLICT (cache_key) DO UPDATE SET value = EXCLUDED.value, model = EXCLUDED.model, created_at = now()
                """, key, operation, json.writeValueAsString(value), model);
    }

    /** Cached values for these keys (missing or unreadable ones are left out); never generates anything. */
    public <T> Map<String, T> findAll(Collection<String> keys, Class<T> type) {
        Map<String, T> found = new HashMap<>();
        if (keys.isEmpty()) {
            return found;
        }
        String placeholders = String.join(",", Collections.nCopies(keys.size(), "?"));
        jdbc.query("SELECT cache_key, value::text FROM llm_cache WHERE cache_key IN (" + placeholders + ")", rs -> {
            String key = rs.getString(1);
            try {
                found.put(key, json.readValue(rs.getString(2), type));
            } catch (JacksonException ex) {
                log.warn("Ignoring unreadable llm_cache entry {}: {}", key, ex.getMessage());
            }
        }, keys.toArray());
        return found;
    }

    private <T> T read(String key, Class<T> type) {
        String stored = jdbc.query("SELECT value::text FROM llm_cache WHERE cache_key = ?",
                rs -> rs.next() ? rs.getString(1) : null, key);
        if (stored == null) {
            return null;
        }
        try {
            return json.readValue(stored, type);
        } catch (JacksonException ex) { // the record changed shape since it was cached: generate it again
            log.warn("Ignoring unreadable llm_cache entry {}: {}", key, ex.getMessage());
            return null;
        }
    }

    static String sha256(String text) {
        try {
            return HexFormat.of().formatHex(
                    MessageDigest.getInstance("SHA-256").digest(text.getBytes(StandardCharsets.UTF_8)));
        } catch (NoSuchAlgorithmException ex) {
            throw new IllegalStateException(ex);
        }
    }
}
