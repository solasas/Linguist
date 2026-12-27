package com.linguist.ai;

import java.time.Duration;
import java.time.Instant;
import java.util.Collection;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.Executor;
import java.util.concurrent.atomic.AtomicBoolean;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.linguist.config.LinguistProperties;

/**
 * A topic per article ("politics", "sports", …) without calling the chat model: each topic from
 * linguist.interest-suggestions is embedded once (per embedding model) and compared with the article chunks the
 * pipeline already embedded; the closest topic wins. Articles without chunks get no topic.
 * The topics are embedded in the background, so a slow or failing provider never delays the feed: until they are
 * ready, stories simply have no topic.
 */
@Service
public class TopicClassifier {

    private static final Logger log = LoggerFactory.getLogger(TopicClassifier.class);

    private final EmbeddingService embeddings;
    private final InterestMatcher matcher;
    private final List<String> topics;
    /** topic → pgvector literal, filled on first use. */
    private final Map<String, String> topicVectors = new ConcurrentHashMap<>();
    private volatile String topicModel;
    static final Duration RETRY_AFTER = Duration.ofMinutes(5);
    private final Executor executor;
    private final AtomicBoolean loading = new AtomicBoolean();
    private volatile Instant nextAttempt = Instant.MIN;

    @Autowired
    public TopicClassifier(EmbeddingService embeddings, InterestMatcher matcher, LinguistProperties properties) {
        this(embeddings, matcher, properties, task -> Thread.ofVirtual().name("topic-vectors").start(task));
    }

    TopicClassifier(EmbeddingService embeddings, InterestMatcher matcher, LinguistProperties properties,
                    Executor executor) {
        this.executor = executor;
        this.embeddings = embeddings;
        this.matcher = matcher;
        this.topics = properties.interestSuggestions() == null ? List.of() : properties.interestSuggestions();
    }

    /** The best topic for each article in lang; empty when topics cannot be embedded (logged, never thrown). */
    public Map<Long, String> topics(String lang, Collection<Long> articleIds) {
        Map<Long, String> best = new HashMap<>();
        if (articleIds.isEmpty() || topics.isEmpty()) {
            return best;
        }
        if (topicVectors.size() < topics.size()) {
            loadInBackground();
        }
        if (topicVectors.size() < topics.size()) {
            return best;
        }
        Map<Long, Double> bestScore = new HashMap<>();
        for (String topic : topics) {
            matcher.articleSimilarities(topicVectors.get(topic), topicModel, lang, articleIds).forEach((id, score) -> {
                if (score > bestScore.getOrDefault(id, Double.NEGATIVE_INFINITY)) {
                    bestScore.put(id, score);
                    best.put(id, topic);
                }
            });
        }
        return best;
    }

    /** At most one attempt at a time, and none for RETRY_AFTER after a failure. */
    private void loadInBackground() {
        if (Instant.now().isBefore(nextAttempt) || !loading.compareAndSet(false, true)) {
            return;
        }
        executor.execute(() -> {
            try {
                for (String topic : topics) {
                    if (!topicVectors.containsKey(topic)) {
                        EmbeddingService.QueryEmbedding e = embeddings.embedQuery("News about " + topic);
                        topicModel = e.model();
                        topicVectors.put(topic, literal(e.vector()));
                    }
                }
            } catch (RuntimeException ex) {
                nextAttempt = Instant.now().plus(RETRY_AFTER);
                log.warn("Topics unavailable, next attempt in {} min: {}", RETRY_AFTER.toMinutes(), ex.getMessage());
            } finally {
                loading.set(false);
            }
        });
    }

    static String literal(float[] vector) {
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < vector.length; i++) {
            if (i > 0) {
                sb.append(',');
            }
            sb.append(vector[i]);
        }
        return sb.append(']').toString();
    }
}
