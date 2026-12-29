package com.linguist.content;

import static org.assertj.core.api.Assertions.assertThat;

import java.time.Instant;
import java.util.List;

import org.junit.jupiter.api.Test;

import com.linguist.content.StoryGroups.Article;
import com.linguist.content.StoryGroups.Match;

/** Joining matching pairs into stories, and the shared-words score used without embeddings. */
class StoryGroupsTest {

    static final Instant NOW = Instant.parse("2026-12-29T08:00:00Z");

    static Article article(long id, long source) {
        return new Article(id, source, NOW);
    }

    @Test
    void joinsReportsOfOneEventAcrossSources() {
        var groups = StoryGroups.group(List.of(article(1, 10), article(2, 20), article(3, 30), article(4, 40)),
                List.of(new Match(1, 2, 0.93, true), new Match(2, 3, 0.85, true), new Match(1, 3, 0.75, false)));
        assertThat(groups).containsOnlyKeys(1L, 2L, 3L);
        assertThat(groups.get(3L)).containsExactly(1L, 2L, 3L);
    }

    @Test
    void aChainOfRelatedStoriesDoesNotBecomeOneStory() {
        // 1 and 3 are not even on the same subject, so 3 stays out of the closer pair.
        var groups = StoryGroups.group(List.of(article(1, 10), article(2, 20), article(3, 30)),
                List.of(new Match(1, 2, 0.93, true), new Match(2, 3, 0.85, true)));
        assertThat(groups).containsOnlyKeys(1L, 2L);
    }

    @Test
    void theSameSubjectAloneIsNotTheSameEvent() {
        assertThat(StoryGroups.group(List.of(article(1, 10), article(2, 20)),
                List.of(new Match(1, 2, 0.78, false)))).isEmpty();
    }

    @Test
    void aStoryHasOneArticlePerSourceTheClosest() {
        var groups = StoryGroups.group(List.of(article(1, 10), article(2, 20), article(3, 20)),
                List.of(new Match(1, 2, 0.82, true), new Match(1, 3, 0.95, true)));
        assertThat(groups).containsOnlyKeys(1L, 3L);
    }

    @Test
    void sharedNamesCountMoreThanCommonWords() {
        WordOverlap overlap = new WordOverlap(List.of(
                new WordOverlap.Text(1, "Tanker vor Ibiza gekentert", "Der Tanker ist vor der Insel gesunken."),
                new WordOverlap.Text(2, "Schiffsunglück vor Ibiza", "Ein Tanker ist gekentert, sagt der Minister."),
                new WordOverlap.Text(3, "Wahl in Bayern", "Der Minister ist vor der Wahl nervös, sagt der Sender."),
                new WordOverlap.Text(4, "Neue Züge", "Der Bahnchef ist vor der Presse zufrieden.")));
        assertThat(overlap.between(1, 2)).isGreaterThan(StoryGroups.SAME_EVENT_WORDS);
        assertThat(overlap.between(1, 3)).isLessThan(StoryGroups.SAME_SUBJECT_WORDS);
        assertThat(overlap.between(1, 1)).isCloseTo(1, org.assertj.core.data.Offset.offset(1e-9));
        assertThat(overlap.between(1, 99)).isZero();
    }

    @Test
    void aLongTickerIsNotEasierThanAShortReportBecauseOfOnePercent() {
        assertThat(StoryVersions.effort(73, 193)).isGreaterThan(StoryVersions.effort(72, 61));
        assertThat(StoryVersions.effort(90, 60)).isLessThan(StoryVersions.effort(80, 40)); // density still leads
    }

    @Test
    void hindiSpellingsWithAndWithoutTheDotAreTheSameWord() {
        WordOverlap overlap = new WordOverlap(List.of(
                new WordOverlap.Text(1, "शेख़ हसीना", ""), new WordOverlap.Text(2, "शेख हसीना", ""),
                new WordOverlap.Text(3, "कश्मीर में बर्फबारी", "")));
        assertThat(overlap.between(1, 2)).isGreaterThan(0.99);
    }
}
