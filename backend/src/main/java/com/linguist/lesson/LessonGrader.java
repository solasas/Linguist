package com.linguist.lesson;

import java.text.Normalizer;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

import com.linguist.ai.LessonDtos.FillBlank;
import com.linguist.ai.LessonDtos.Lesson;
import com.linguist.ai.LessonDtos.Question;
import com.linguist.config.InvalidRequestException;
import com.linguist.lesson.LessonDtos.Answers;
import com.linguist.lesson.LessonDtos.FillBlankResult;
import com.linguist.lesson.LessonDtos.QuestionResult;

/** Grades an attempt in plain Java (never with the LLM). Unanswered items (null) count as wrong. */
public final class LessonGrader {

    private LessonGrader() {}

    /** score = correct / total, between 0 and 1. */
    public record Grade(double score, int correct, int total, List<QuestionResult> questions,
                        List<FillBlankResult> fillInBlank) {}

    public static Grade grade(Lesson lesson, Answers answers) {
        if (answers.questions().size() != lesson.questions().size()
                || answers.fillInBlank().size() != lesson.fillInBlank().size()) {
            throw new InvalidRequestException("Expected " + lesson.questions().size() + " question answers and "
                    + lesson.fillInBlank().size() + " fill-in-blank answers");
        }
        List<QuestionResult> questions = new ArrayList<>();
        int correct = 0;
        for (int i = 0; i < lesson.questions().size(); i++) {
            Question q = lesson.questions().get(i);
            Integer chosen = answers.questions().get(i);
            boolean right = chosen != null && chosen == q.correctIndex();
            correct += right ? 1 : 0;
            questions.add(new QuestionResult(i, chosen, q.correctIndex(), right, q.explanation(), q.evidence()));
        }
        List<FillBlankResult> blanks = new ArrayList<>();
        for (int i = 0; i < lesson.fillInBlank().size(); i++) {
            FillBlank f = lesson.fillInBlank().get(i);
            String given = answers.fillInBlank().get(i);
            boolean right = given != null && normalize(given).equals(normalize(f.answer()));
            correct += right ? 1 : 0;
            blanks.add(new FillBlankResult(i, given, f.answer(), right));
        }
        int total = questions.size() + blanks.size();
        double score = total == 0 ? 0.0 : (double) correct / total;
        return new Grade(score, correct, total, questions, blanks);
    }

    /** Same word regardless of case, Unicode form, surrounding spaces or punctuation. */
    static String normalize(String word) {
        return Normalizer.normalize(word, Normalizer.Form.NFC).strip()
                .replaceAll("^[\\p{P}\\s]+|[\\p{P}\\s]+$", "")
                .toLowerCase(Locale.ROOT);
    }
}
