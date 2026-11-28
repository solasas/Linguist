package com.linguist.ai;

import java.text.Normalizer;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

import com.linguist.ai.LessonDtos.FillBlank;
import com.linguist.ai.LessonDtos.Lesson;
import com.linguist.ai.LessonDtos.Question;
import com.linguist.ai.LessonDtos.VocabItem;
import com.linguist.ai.ReaderAiDtos.GrammarNote;

/** Plain-code checks of a generated lesson against the article it was made from. */
public final class LessonValidator {

    public static final String BLANK = "___";
    static final int OPTIONS = 4;

    private LessonValidator() {}

    /** Content problems Bean Validation cannot see; empty when the lesson is usable as is. */
    public static List<String> problems(Lesson lesson, String articleText) {
        List<String> problems = new ArrayList<>();
        List<VocabItem> vocabulary = nullSafe(lesson.vocabulary());
        for (int i = 0; i < vocabulary.size(); i++) {
            VocabItem v = vocabulary.get(i);
            if (v == null || !appearsIn(v.sentenceFromArticle(), articleText)) {
                problems.add("vocabulary[" + i + "].sentenceFromArticle is not in the article");
            }
        }
        if (lesson.grammar() == null || !appearsIn(lesson.grammar().exampleFromSentence(), articleText)) {
            problems.add("grammar.exampleFromSentence is not in the article");
        }
        List<Question> questions = nullSafe(lesson.questions());
        for (int i = 0; i < questions.size(); i++) {
            Question q = questions.get(i);
            if (q == null || q.correctIndex() < 0 || q.correctIndex() >= OPTIONS) {
                problems.add("questions[" + i + "].correctIndex is not 0-3");
            } else if (!appearsIn(q.evidence(), articleText)) {
                problems.add("questions[" + i + "].evidence is not in the article");
            }
        }
        List<FillBlank> blanks = nullSafe(lesson.fillInBlank());
        for (int i = 0; i < blanks.size(); i++) {
            if (!usable(blanks.get(i))) {
                problems.add("fillInBlank[" + i + "] has no " + BLANK + " or no answer");
            }
        }
        return problems;
    }

    /**
     * Keeps only the items that pass every check (structure and article checks); grammar becomes null if bad,
     * and a question's evidence becomes null when it is not in the article.
     */
    public static Lesson dropBadItems(Lesson lesson, String articleText) {
        List<VocabItem> vocabulary = nullSafe(lesson.vocabulary()).stream()
                .filter(v -> v != null && !blank(v.lemma()) && !blank(v.meaning())
                        && appearsIn(v.sentenceFromArticle(), articleText))
                .limit(5).toList();
        GrammarNote g = lesson.grammar();
        GrammarNote grammar = g != null && !blank(g.pattern()) && !blank(g.explanation())
                && appearsIn(g.exampleFromSentence(), articleText) ? g : null;
        List<Question> questions = nullSafe(lesson.questions()).stream()
                .filter(LessonValidator::usable).limit(5)
                .map(q -> appearsIn(q.evidence(), articleText) ? q : withoutEvidence(q)).toList();
        List<FillBlank> blanks = nullSafe(lesson.fillInBlank()).stream()
                .filter(LessonValidator::usable).limit(2).toList();
        return new Lesson(vocabulary, grammar, questions, blanks);
    }

    /** True when the lesson still has something to learn and something to answer. */
    public static boolean isUsable(Lesson lesson) {
        return !lesson.vocabulary().isEmpty() && !(lesson.questions().isEmpty() && lesson.fillInBlank().isEmpty());
    }

    /**
     * Whether fragment occurs in the article, ignoring case, Unicode form, whitespace, and quote/dash style
     * (models often turn „…“ into "…").
     */
    public static boolean appearsIn(String fragment, String articleText) {
        if (blank(fragment) || articleText == null) {
            return false;
        }
        return normalize(articleText).contains(normalize(fragment));
    }

    static String normalize(String text) {
        return Normalizer.normalize(text, Normalizer.Form.NFC)
                .replaceAll("[\"„“”«»‹›]", "\"")
                .replaceAll("[‘’‚′`]", "'")
                .replaceAll("[‐‑‒–—]", "-")
                .replaceAll("\\s+", " ")
                .strip()
                .toLowerCase(Locale.ROOT);
    }

    /** A question whose evidence is not in the article keeps everything else; the app then shows no quote. */
    private static Question withoutEvidence(Question q) {
        return new Question(q.question(), q.questionTranslation(), q.options(), q.correctIndex(), q.explanation(), null);
    }

    private static boolean usable(Question q) {
        return q != null && !blank(q.question()) && q.options() != null && q.options().size() == OPTIONS
                && q.options().stream().noneMatch(LessonValidator::blank)
                && q.correctIndex() >= 0 && q.correctIndex() < OPTIONS;
    }

    private static boolean usable(FillBlank f) {
        return f != null && !blank(f.answer()) && f.sentenceWithBlank() != null && f.sentenceWithBlank().contains(BLANK);
    }

    private static boolean blank(String s) {
        return s == null || s.isBlank();
    }

    private static <T> List<T> nullSafe(List<T> list) {
        return list == null ? List.of() : list;
    }
}
