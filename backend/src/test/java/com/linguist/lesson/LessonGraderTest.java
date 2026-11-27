package com.linguist.lesson;

import static com.linguist.ai.LessonFixtures.valid;
import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.assertj.core.api.Assertions.within;

import java.util.Arrays;
import java.util.List;

import org.junit.jupiter.api.Test;

import com.linguist.config.InvalidRequestException;
import com.linguist.lesson.LessonDtos.Answers;
import com.linguist.lesson.LessonDtos.FillBlankResult;
import com.linguist.lesson.LessonDtos.QuestionResult;
import com.linguist.lesson.LessonGrader.Grade;

/** valid() has correct indexes 0, 1, 2, 3, 0 and blanks "Kunden", "günstiger". */
class LessonGraderTest {

    @Test
    void allCorrectScoresOne() {
        Grade grade = LessonGrader.grade(valid(), new Answers(List.of(0, 1, 2, 3, 0), List.of("Kunden", "günstiger")));

        assertThat(grade.score()).isEqualTo(1.0);
        assertThat(grade.correct()).isEqualTo(7);
        assertThat(grade.total()).isEqualTo(7);
        assertThat(grade.questions()).allMatch(QuestionResult::correct);
    }

    @Test
    void scoreIsTheShareOfCorrectItemsWithPerItemResults() {
        Grade grade = LessonGrader.grade(valid(), new Answers(List.of(0, 0, 2, 1, 0), List.of("Kunde", "günstiger")));

        assertThat(grade.correct()).isEqualTo(4);
        assertThat(grade.score()).isCloseTo(4 / 7.0, within(1e-9));
        QuestionResult second = grade.questions().get(1);
        assertThat(second.correct()).isFalse();
        assertThat(second.chosenIndex()).isZero();
        assertThat(second.correctIndex()).isEqualTo(1);
        assertThat(second.explanation()).isNotBlank();
        assertThat(grade.fillInBlank().get(0)).isEqualTo(new FillBlankResult(0, "Kunde", "Kunden", false));
    }

    @Test
    void blanksIgnoreCaseSpacesPunctuationAndUnicodeForm() {
        String decomposed = java.text.Normalizer.normalize("GÜNSTIGER", java.text.Normalizer.Form.NFD);
        Grade grade = LessonGrader.grade(valid(), new Answers(List.of(0, 1, 2, 3, 0), List.of("  kunden. ", decomposed)));

        assertThat(grade.fillInBlank()).allMatch(FillBlankResult::correct);
    }

    @Test
    void unansweredAndOutOfRangeAnswersAreWrong() {
        Grade grade = LessonGrader.grade(valid(),
                new Answers(Arrays.asList(null, 7, -1, 3, 0), Arrays.asList(null, " ")));

        assertThat(grade.correct()).isEqualTo(2);
        assertThat(grade.questions().get(0).chosenIndex()).isNull();
        assertThat(grade.fillInBlank()).noneMatch(FillBlankResult::correct);
    }

    @Test
    void answerCountsMustMatchTheLesson() {
        assertThatThrownBy(() -> LessonGrader.grade(valid(), new Answers(List.of(0, 1), List.of("a", "b"))))
                .isInstanceOf(InvalidRequestException.class).hasMessageContaining("5 question answers");
        assertThatThrownBy(() -> LessonGrader.grade(valid(), new Answers(List.of(0, 1, 2, 3, 0), List.of("a"))))
                .isInstanceOf(InvalidRequestException.class);
    }

    @Test
    void aLessonWithNothingToAnswerScoresZero() {
        var empty = new com.linguist.ai.LessonDtos.Lesson(valid().vocabulary(), null, List.of(), List.of());
        assertThat(LessonGrader.grade(empty, new Answers(List.of(), List.of())).score()).isZero();
    }
}
