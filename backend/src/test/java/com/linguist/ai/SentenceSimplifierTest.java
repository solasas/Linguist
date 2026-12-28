package com.linguist.ai;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyMap;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.function.Function;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.core.io.ClassPathResource;

import com.linguist.ai.SentenceSimplifier.Easier;
import com.linguist.ai.SentenceSimplifier.HardSentence;
import com.linguist.ai.SentenceSimplifier.MeaningCheck;
import com.linguist.ai.SentenceSimplifier.Rewrite;
import com.linguist.ai.SentenceSimplifier.Rewrites;
import com.linguist.ai.SentenceSimplifier.Stored;
import com.linguist.ai.SentenceSimplifier.Verdict;

class SentenceSimplifierTest {

    static final HardSentence HARD = new HardSentence(7, "Die Lage ist seit 2 Monaten angespannt.", List.of("Lage", "angespannt"));

    final ExplainService model = mock(ExplainService.class);
    final LlmCacheService cache = mock(LlmCacheService.class);
    SentenceSimplifier simplifier;

    /** Every word starting with "x" is new to the learner. */
    static final Function<Map<Long, String>, Map<Long, List<String>>> X_IS_NEW = texts -> {
        Map<Long, List<String>> words = new HashMap<>();
        texts.forEach((id, t) -> words.put(id, Arrays.stream(t.split(" ")).filter(w -> w.startsWith("x")).toList()));
        return words;
    };

    @BeforeEach
    void setUp() {
        simplifier = new SentenceSimplifier(model, cache, "test-model",
                new ClassPathResource("prompts/easier_sentences.st"), new ClassPathResource("prompts/check_easier.st"));
        when(cache.key(anyString(), anyMap())).thenReturn("k");
        when(model.call(anyString(), anyMap(), eq(MeaningCheck.class))).thenReturn(judged("same"));
    }

    void answers(String first, String... more) {
        when(model.call(anyString(), anyMap(), eq(Rewrites.class))).thenReturn(rewrites(first),
                Arrays.stream(more).map(SentenceSimplifierTest::rewrites).toArray(Rewrites[]::new));
    }

    static MeaningCheck judged(String verdict) {
        return new MeaningCheck(List.of(new Verdict(1, "It is tense.", "It is hard.", verdict)));
    }

    static Rewrites rewrites(String text) {
        return new Rewrites(List.of(new Rewrite(1, text)));
    }

    List<Easier> run() {
        return simplifier.simplify("de", "A2", "Titel", List.of(HARD), X_IS_NEW);
    }

    @Test
    void keepsAGoodRewriteAndStoresItWithTheModelName() {
        answers("Es ist seit 2 Monaten schwer.");
        assertThat(run()).containsExactly(new Easier(7, "Es ist seit 2 Monaten schwer.", "k"));
        verify(cache).store("k", "easier_sentence", "test-model", new Stored(7, "Es ist seit 2 Monaten schwer."));
        verify(model, times(1)).call(anyString(), anyMap(), eq(Rewrites.class));
    }

    @Test
    void triesOnceMoreWhenNewWordsAreLeftAndKeepsTheBetterVersion() {
        answers("Es ist seit 2 Monaten xschwer.", "Es ist seit 2 Monaten xy xz.");
        assertThat(run()).extracting(Easier::text).containsExactly("Es ist seit 2 Monaten xschwer.");
        verify(model, times(2)).call(anyString(), anyMap(), eq(Rewrites.class));
    }

    @Test
    void aRewriteThatIsNotEasierIsDroppedAndThatIsRemembered() {
        answers("xa xb xc ist es hier.", "xa xb ist es hier.");
        assertThat(run()).isEmpty();
        verify(cache).store("k", "easier_sentence", "test-model", new Stored(7, null));
        verify(model, never()).call(anyString(), anyMap(), eq(MeaningCheck.class));
    }

    @Test
    void aRewriteWithAChangedMeaningIsDropped() {
        answers("Es ist seit 2 Monaten schwer.");
        when(model.call(anyString(), anyMap(), eq(MeaningCheck.class))).thenReturn(judged("different"), new MeaningCheck(List.of()));
        assertThat(run()).isEmpty();
        assertThat(run()).isEmpty(); // not judged at all
    }

    @Test
    void nothingIsStoredWhenTheMeaningCheckFails() {
        answers("Es ist seit 2 Monaten schwer.");
        when(model.call(anyString(), anyMap(), eq(MeaningCheck.class))).thenThrow(new AiResultException("invalid twice"));
        assertThatThrownBy(this::run).isInstanceOf(AiResultException.class);
        verify(cache, never()).store(anyString(), anyString(), anyString(), any());
    }

    @Test
    void cachedAnswersNeedNoModel() {
        when(cache.findAll(any(), eq(Stored.class))).thenReturn(Map.of("k", new Stored(7, "Es ist schwer.")));
        assertThat(run()).extracting(Easier::text).containsExactly("Es ist schwer.");
        verify(model, never()).call(anyString(), anyMap(), any());
        assertThat(simplifier.find("k", 7)).isEqualTo("Es ist schwer.");
        assertThat(simplifier.find("k", 8)).isNull();
    }

    @Test
    void inventedNumbersNewYouAndVeryDifferentLengthsAreNotPlausible() {
        assertThat(SentenceSimplifier.plausible("Es sind 12 Schiffe dort.", "Dort sind 12 Schiffe.")).isTrue();
        assertThat(SentenceSimplifier.plausible("Es sind 12 Schiffe dort.", "Dort sind 20 Schiffe.")).isFalse();
        assertThat(SentenceSimplifier.plausible("Ihr Vater war Minister.", "Dein Vater war Minister.")).isFalse();
        assertThat(SentenceSimplifier.plausible("Il a été tué.", "Il a été tue.")).isFalse();
        assertThat(SentenceSimplifier.plausible("Il a été tué hier.", "Hier il a été tué.")).isTrue();
        assertThat(SentenceSimplifier.plausible("Wie geht es dir?", "Geht es dir gut?")).isTrue();
        assertThat(SentenceSimplifier.plausible("Es ist kalt.", "Es ist kalt. ".repeat(10))).isFalse();
    }
}
