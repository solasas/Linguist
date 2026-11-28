package com.linguist.ai;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.validation.Valid;
import jakarta.validation.constraints.AssertTrue;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;

import com.linguist.ai.ReaderAiDtos.GrammarNote;

/**
 * Structured LLM output for a lesson (ChatClient .entity(Lesson.class)). The @Size rules describe a complete
 * answer; after the one retry, LessonValidator may drop bad items, so a stored lesson can hold fewer.
 */
public final class LessonDtos {

    private LessonDtos() {}

    public record Lesson(
            @NotNull @Size(min = 5, max = 5) List<@NotNull @Valid VocabItem> vocabulary,
            @NotNull @Valid GrammarNote grammar,
            @NotNull @Size(min = 5, max = 5) List<@NotNull @Valid Question> questions,
            @NotNull @Size(min = 2, max = 2) List<@NotNull @Valid FillBlank> fillInBlank) {}

    /** sentenceFromArticle must be copied from the article (checked in LessonValidator). */
    public record VocabItem(@NotBlank String lemma, @NotBlank String meaning, @NotBlank String sentenceFromArticle) {}

    /**
     * question and options in the target language, questionTranslation in the explanation language; evidence:
     * the article sentence that contains the answer, copied exactly (LessonValidator clears it otherwise).
     * Lessons stored before questionTranslation and evidence existed have them null.
     */
    public record Question(
            @NotBlank String question,
            String questionTranslation,
            @NotNull @Size(min = 4, max = 4) List<@NotBlank String> options,
            @Min(0) @Max(3) int correctIndex,
            @NotBlank String explanation,
            String evidence) {

        /** Required when generated, optional in stored lessons (older ones have none); see Question docs. */
        @JsonIgnore
        @AssertTrue(message = "questionTranslation and evidence are required")
        public boolean isComplete() {
            return questionTranslation != null && !questionTranslation.isBlank() && evidence != null && !evidence.isBlank();
        }
    }

    /** sentenceWithBlank contains LessonValidator.BLANK where answer goes. */
    public record FillBlank(@NotBlank String sentenceWithBlank, @NotBlank String answer, String hint) {}
}
