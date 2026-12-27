package com.linguist.ai;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyCollection;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import java.util.List;
import java.util.Map;

import org.junit.jupiter.api.Test;

import com.linguist.config.LinguistProperties;

class TopicClassifierTest {

    final EmbeddingService embeddings = mock(EmbeddingService.class);
    final InterestMatcher matcher = mock(InterestMatcher.class);
    final TopicClassifier classifier = new TopicClassifier(embeddings, matcher,
            new LinguistProperties(null, List.of("politics", "sports")), Runnable::run);

    @Test
    void eachArticleGetsItsClosestTopicAndTopicsAreEmbeddedOnce() {
        when(embeddings.embedQuery("News about politics")).thenReturn(new EmbeddingService.QueryEmbedding(new float[] {1, 0}, "m"));
        when(embeddings.embedQuery("News about sports")).thenReturn(new EmbeddingService.QueryEmbedding(new float[] {0, 1}, "m"));
        when(matcher.articleSimilarities(eq("[1.0,0.0]"), eq("m"), eq("de"), anyCollection()))
                .thenReturn(Map.of(1L, 0.9, 2L, 0.2));
        when(matcher.articleSimilarities(eq("[0.0,1.0]"), eq("m"), eq("de"), anyCollection()))
                .thenReturn(Map.of(1L, 0.1, 2L, 0.7));

        assertThat(classifier.topics("de", List.of(1L, 2L, 3L))).containsExactlyInAnyOrderEntriesOf(
                Map.of(1L, "politics", 2L, "sports"));
        classifier.topics("de", List.of(1L));
        verify(embeddings, times(2)).embedQuery(any());
    }

    @Test
    void noTopicsWhenEmbeddingFails() {
        when(embeddings.embedQuery(any())).thenThrow(new IllegalStateException("provider down"));
        assertThat(classifier.topics("de", List.of(1L))).isEmpty();
    }

    @Test
    void theFeedNeverWaitsForTopicsAndAFailureIsNotRetriedStraightAway() {
        List<Runnable> queued = new java.util.ArrayList<>();
        TopicClassifier slow = new TopicClassifier(embeddings, matcher,
                new LinguistProperties(null, List.of("politics", "sports")), queued::add);
        when(embeddings.embedQuery(any())).thenThrow(new IllegalStateException("provider down"));

        assertThat(slow.topics("de", List.of(1L))).isEmpty(); // answered while the task is still waiting
        slow.topics("de", List.of(1L));
        assertThat(queued).hasSize(1);

        queued.getFirst().run();
        slow.topics("de", List.of(1L));
        assertThat(queued).hasSize(1);
    }
}
