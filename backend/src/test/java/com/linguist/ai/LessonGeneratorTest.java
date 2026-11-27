package com.linguist.ai;

import static com.linguist.ai.LessonFixtures.ARTICLE;
import static com.linguist.ai.LessonFixtures.question;
import static com.linguist.ai.LessonFixtures.valid;
import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyMap;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import java.util.List;
import java.util.Map;
import java.util.function.Consumer;

import jakarta.validation.Validation;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.mockito.ArgumentCaptor;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.ai.chat.client.ChatClient.CallResponseSpec;
import org.springframework.ai.chat.client.ChatClient.ChatClientRequestSpec;
import org.springframework.ai.chat.client.ChatClient.PromptUserSpec;
import org.springframework.core.io.ClassPathResource;

import com.linguist.ai.LessonDtos.Lesson;
import com.linguist.ai.LessonDtos.VocabItem;
import com.linguist.ai.LessonGenerator.CandidateWord;
import com.linguist.ai.LessonGenerator.GeneratedLesson;
import com.linguist.ai.LessonGenerator.LessonInput;

/** The validation step around the model call: accept, regenerate once, then drop bad items. */
class LessonGeneratorTest {

    static final LessonInput INPUT = new LessonInput("de", "en", "B1", "Bahn wird teurer", ARTICLE,
            List.of(new CandidateWord("erhöhen", "VERB", "erhöht"), new CandidateWord("Kunde", "NOUN", "Kunden")));

    final ChatClient chatClient = mock(ChatClient.class);
    final ChatClientRequestSpec request = mock(ChatClientRequestSpec.class);
    final CallResponseSpec response = mock(CallResponseSpec.class);
    final LessonGenerator generator = new LessonGenerator(chatClient,
            Validation.buildDefaultValidatorFactory().getValidator(), CacheStubs.passThrough(), "meta/test-model",
            new ClassPathResource("prompts/lesson.st"));

    @BeforeEach
    @SuppressWarnings("unchecked")
    void setUp() {
        when(chatClient.prompt()).thenReturn(request);
        when(request.user(any(Consumer.class))).thenReturn(request);
        when(request.call()).thenReturn(response);
    }

    /** A lesson whose third vocabulary sentence is invented and whose second question has correctIndex 5. */
    static Lesson withBadItems() {
        List<VocabItem> vocabulary = new java.util.ArrayList<>(valid().vocabulary());
        vocabulary.set(2, new VocabItem("Zug", "train", "Der Zug fährt ab."));
        return new Lesson(vocabulary, valid().grammar(),
                List.of(question(0), question(5), question(2), question(3), question(1)), valid().fillInBlank());
    }

    @Test
    void aValidLessonIsAcceptedAtOnceWithTheModelName() {
        when(response.entity(Lesson.class)).thenReturn(valid());

        GeneratedLesson result = generator.generate(INPUT);

        assertThat(result.lesson()).isEqualTo(valid());
        assertThat(result.model()).isEqualTo("meta/test-model");
        assertThat(result.cleaned()).isFalse();
        verify(response, times(1)).entity(Lesson.class);
    }

    @Test
    @SuppressWarnings("unchecked")
    void thePromptGetsTheArticleLevelLanguagesAndCandidateWords() {
        when(response.entity(Lesson.class)).thenReturn(valid());
        generator.generate(INPUT);

        ArgumentCaptor<Consumer<PromptUserSpec>> user = ArgumentCaptor.forClass(Consumer.class);
        verify(request).user(user.capture());
        PromptUserSpec spec = mock(PromptUserSpec.class);
        when(spec.text(anyString())).thenReturn(spec);
        when(spec.params(anyMap())).thenReturn(spec);
        user.getValue().accept(spec);
        ArgumentCaptor<Map<String, Object>> params = ArgumentCaptor.forClass(Map.class);
        verify(spec).params(params.capture());

        assertThat(params.getValue()).containsEntry("target_language", "German")
                .containsEntry("explanation_language", "English").containsEntry("level", "B1")
                .containsEntry("article", ARTICLE).containsEntry("title", "Bahn wird teurer");
        assertThat((String) params.getValue().get("candidate_words"))
                .isEqualTo("- erhöhen (VERB, \"erhöht\")\n- Kunde (NOUN, \"Kunden\")");
    }

    @Test
    void aFailedCheckRegeneratesOnce() {
        when(response.entity(Lesson.class)).thenReturn(withBadItems(), valid());

        GeneratedLesson result = generator.generate(INPUT);

        assertThat(result.lesson()).isEqualTo(valid());
        assertThat(result.cleaned()).isFalse();
        verify(response, times(2)).entity(Lesson.class);
    }

    @Test
    void twoFailedChecksDropTheBadItemsOfTheSecondAnswer() {
        when(response.entity(Lesson.class)).thenReturn(withBadItems(), withBadItems());

        GeneratedLesson result = generator.generate(INPUT);

        assertThat(result.cleaned()).isTrue();
        assertThat(result.lesson().vocabulary()).hasSize(4).extracting(VocabItem::lemma).doesNotContain("Zug");
        assertThat(result.lesson().questions()).hasSize(4).allMatch(q -> q.correctIndex() >= 0 && q.correctIndex() <= 3);
        assertThat(result.lesson().grammar()).isEqualTo(valid().grammar());
        assertThat(result.lesson().fillInBlank()).hasSize(2);
        verify(response, times(2)).entity(Lesson.class);
    }

    @Test
    void anUnreadableAnswerIsRegenerated() {
        when(response.entity(Lesson.class)).thenThrow(new IllegalStateException("not JSON")).thenReturn(valid());

        assertThat(generator.generate(INPUT).lesson()).isEqualTo(valid());
    }

    @Test
    void failsWhenNothingUsableIsLeft() {
        Lesson invented = new Lesson(List.of(new VocabItem("Zug", "train", "Erfunden.")), null,
                List.of(question(9)), List.of());
        when(response.entity(Lesson.class)).thenReturn(invented, invented);
        assertThatThrownBy(() -> generator.generate(INPUT)).isInstanceOf(AiResultException.class);

        when(response.entity(Lesson.class)).thenThrow(new IllegalStateException("not JSON"));
        assertThatThrownBy(() -> generator.generate(INPUT)).isInstanceOf(AiResultException.class)
                .hasMessageContaining("no readable answer");
    }
}
