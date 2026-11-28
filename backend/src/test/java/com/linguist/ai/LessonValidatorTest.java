package com.linguist.ai;

import static com.linguist.ai.LessonFixtures.ARTICLE;
import static com.linguist.ai.LessonFixtures.question;
import static com.linguist.ai.LessonFixtures.valid;
import static org.assertj.core.api.Assertions.assertThat;

import java.util.ArrayList;
import java.util.List;

import org.junit.jupiter.api.Test;

import com.linguist.ai.LessonDtos.FillBlank;
import com.linguist.ai.LessonDtos.Lesson;
import com.linguist.ai.LessonDtos.Question;
import com.linguist.ai.LessonDtos.VocabItem;
import com.linguist.ai.ReaderAiDtos.GrammarNote;

class LessonValidatorTest {

    static Lesson withVocabulary(Lesson l, List<VocabItem> v) {
        return new Lesson(v, l.grammar(), l.questions(), l.fillInBlank());
    }

    @Test
    void aGoodLessonHasNoProblems() {
        assertThat(LessonValidator.problems(valid(), ARTICLE)).isEmpty();
    }

    @Test
    void sentencesMatchDespiteCaseSpacesAndQuoteStyle() {
        assertThat(LessonValidator.appearsIn("der verband \"pro bahn\"  kritisiert", ARTICLE)).isTrue();
        assertThat(LessonValidator.appearsIn("Die Bahn senkt die Preise.", ARTICLE)).isFalse();
        assertThat(LessonValidator.appearsIn(" ", ARTICLE)).isFalse();
        assertThat(LessonValidator.appearsIn(null, ARTICLE)).isFalse();
    }

    @Test
    void reportsInventedVocabularySentencesAndGrammarExamples() {
        List<VocabItem> vocabulary = new ArrayList<>(valid().vocabulary());
        vocabulary.set(2, new VocabItem("Zug", "train", "Der Zug fährt pünktlich ab."));
        Lesson lesson = new Lesson(vocabulary, new GrammarNote("Perfekt", "…", "hat erhöht"),
                valid().questions(), valid().fillInBlank());

        assertThat(LessonValidator.problems(lesson, ARTICLE)).containsExactly(
                "vocabulary[2].sentenceFromArticle is not in the article",
                "grammar.exampleFromSentence is not in the article");
    }

    @Test
    void reportsCorrectIndexOutsideZeroToThreeAndBrokenBlanks() {
        Lesson lesson = new Lesson(valid().vocabulary(), valid().grammar(),
                List.of(question(0), question(4), question(-1), question(3), question(2)),
                List.of(new FillBlank("Viele Kunden sind verärgert.", "Kunden", null), valid().fillInBlank().get(1)));

        assertThat(LessonValidator.problems(lesson, ARTICLE)).containsExactly(
                "questions[1].correctIndex is not 0-3",
                "questions[2].correctIndex is not 0-3",
                "fillInBlank[0] has no ___ or no answer");
    }

    @Test
    void dropBadItemsKeepsOnlyCheckedItems() {
        Question threeOptions = new Question("?", "?", List.of("a", "b", "c"), 0, "e", null);
        Lesson messy = new Lesson(
                List.of(valid().vocabulary().get(0), new VocabItem("Zug", "train", "Erfunden."),
                        new VocabItem("", "x", "Viele Kunden sind verärgert.")),
                new GrammarNote("Perfekt", "…", "nicht im Text"),
                List.of(question(1), question(7), threeOptions),
                List.of(valid().fillInBlank().get(0), new FillBlank("ohne Lücke", "x", null)));

        Lesson cleaned = LessonValidator.dropBadItems(messy, ARTICLE);

        assertThat(cleaned.vocabulary()).extracting(VocabItem::lemma).containsExactly("erhöhen");
        assertThat(cleaned.grammar()).isNull();
        assertThat(cleaned.questions()).containsExactly(question(1));
        assertThat(cleaned.fillInBlank()).containsExactly(valid().fillInBlank().get(0));
        assertThat(LessonValidator.isUsable(cleaned)).isTrue();
        assertThat(LessonValidator.dropBadItems(valid(), ARTICLE)).isEqualTo(valid());
    }

    @Test
    void aLessonWithoutVocabularyOrWithoutExercisesIsNotUsable() {
        Lesson noVocabulary = withVocabulary(valid(), List.of());
        Lesson noExercises = new Lesson(valid().vocabulary(), null, List.of(), List.of());
        assertThat(LessonValidator.isUsable(noVocabulary)).isFalse();
        assertThat(LessonValidator.isUsable(noExercises)).isFalse();
    }

    @Test
    void evidenceMustComeFromTheArticle() {
        Question invented = new Question("Was erhöht die Bahn?", "What is the railway raising?",
                List.of("a", "b", "c", "d"), 0, "e", "Das steht nicht im Text.");
        Lesson lesson = new Lesson(valid().vocabulary(), valid().grammar(), List.of(invented, question(1)),
                valid().fillInBlank());
        assertThat(LessonValidator.problems(lesson, ARTICLE)).containsExactly("questions[0].evidence is not in the article");
        Lesson kept = LessonValidator.dropBadItems(lesson, ARTICLE);
        assertThat(kept.questions()).hasSize(2);
        assertThat(kept.questions().get(0).evidence()).isNull();
        assertThat(kept.questions().get(1).evidence()).isEqualTo("Die Bahn erhöht im Januar die Preise.");
    }
}
