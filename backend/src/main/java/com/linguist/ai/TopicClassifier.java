package com.linguist.ai;

import java.util.Collection;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import com.linguist.config.LinguistProperties;

/**
 * A topic per article ("politics", "sports", …) without calling the chat model: each topic from
 * linguist.interest-suggestions is embedded once (per embedding model) and compared with the article chunks the
 * pipeline already embedded; the closest topic wins. Articles without chunks get no topic.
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

    public TopicClassifier(EmbeddingService embeddings, InterestMatcher matcher, LinguistProperties properties) {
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
        try {
            ensureTopicVectors();
        } catch (RuntimeException ex) {
            log.warn("Topics unavailable: {}", ex.getMessage());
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

    private synchronized void ensureTopicVectors() {
        if (topicVectors.size() == topics.size()) {
            return;
        }
        for (String topic : topics) {
            EmbeddingService.QueryEmbedding e = embeddings.embedQuery("News about " + topic);
            topicVectors.put(topic, literal(e.vector()));
            topicModel = e.model();
        }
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
