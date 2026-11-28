package com.linguist.lesson;

import java.time.Instant;
import java.util.List;

import jakarta.validation.Valid;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;

import com.linguist.ai.LessonDtos.VocabItem;
import com.linguist.ai.ReaderAiDtos.GrammarNote;

public final class LessonDtos {

    private LessonDtos() {}

    /** A lesson as the learner sees it: answers and explanations stay on the server until an attempt. */
    public record LessonView(long id, long articleId, String targetLanguage, String cefrLevel,
                             List<VocabItem> vocabulary, GrammarNote grammar, List<QuestionView> questions,
                             List<FillBlankView> fillInBlank, String model, Instant createdAt) {}

    /** questionTranslation is null for lessons generated before it existed. */
    public record QuestionView(int index, String question, String questionTranslation, List<String> options) {}

    public record FillBlankView(int index, String sentenceWithBlank, String hint) {}

    /** POST /api/lessons/{id}/attempt */
    public record AttemptRequest(@NotNull @Valid Answers answers) {}

    /**
     * questions: the chosen option index per question (null = unanswered);
     * fillInBlank: the word typed per blank (null = unanswered). Lists follow the lesson's order.
     */
    public record Answers(@NotNull @Size(max = 20) List<Integer> questions,
                          @NotNull @Size(max = 20) List<@Size(max = 100) String> fillInBlank) {}

    /** POST /api/lessons/{id}/questions/{index}/check */
    public record CheckRequest(@NotNull @Min(0) @Max(3) Integer chosenIndex) {}

    /** Instant feedback for one multiple-choice answer (graded in plain Java, nothing stored). */
    /** evidence: the article sentence that contains the answer (null if unknown). */
    public record QuestionCheck(int index, int chosenIndex, boolean correct, int correctIndex, String explanation,
                                String evidence) {}

    public record AttemptResult(long attemptId, long lessonId, double score, int correct, int total,
                                List<QuestionResult> questions, List<FillBlankResult> fillInBlank,
                                Instant completedAt) {}

    public record QuestionResult(int index, Integer chosenIndex, int correctIndex, boolean correct,
                                 String explanation, String evidence) {}

    public record FillBlankResult(int index, String given, String answer, boolean correct) {}
}
