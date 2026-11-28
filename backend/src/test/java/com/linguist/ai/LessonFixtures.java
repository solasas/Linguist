package com.linguist.ai;

import java.util.List;

import com.linguist.ai.LessonDtos.FillBlank;
import com.linguist.ai.LessonDtos.Lesson;
import com.linguist.ai.LessonDtos.Question;
import com.linguist.ai.LessonDtos.VocabItem;
import com.linguist.ai.ReaderAiDtos.GrammarNote;

/** A small German article and a lesson that passes every check against it. */
public final class LessonFixtures {

    private LessonFixtures() {}

    public static final String ARTICLE = "Die Bahn erhöht im Januar die Preise. Viele Kunden sind verärgert. "
            + "Der Verband „Pro Bahn“ kritisiert die Entscheidung. Die Regierung will den Nahverkehr fördern. "
            + "Ein neues Ticket soll günstiger werden.";

    public static Question question(int correctIndex) {
        return new Question("Was erhöht die Bahn?", "What is the railway raising?",
                List.of("Die Preise", "Die Löhne", "Die Steuern", "Die Mieten"),
                correctIndex, "The first sentence says the railway is raising prices.",
                "Die Bahn erhöht im Januar die Preise.");
    }

    public static Lesson valid() {
        return new Lesson(
                List.of(new VocabItem("erhöhen", "to raise", "Die Bahn erhöht im Januar die Preise."),
                        new VocabItem("Kunde", "customer", "Viele Kunden sind verärgert."),
                        new VocabItem("kritisieren", "to criticise", "Der Verband \"Pro Bahn\" kritisiert die Entscheidung."),
                        new VocabItem("fördern", "to support", "Die Regierung will den Nahverkehr fördern."),
                        new VocabItem("günstig", "cheap", "Ein neues Ticket soll günstiger werden.")),
                new GrammarNote("Modal verb + infinitive", "wollen/sollen send the infinitive to the end.",
                        "will den Nahverkehr fördern"),
                List.of(question(0), question(1), question(2), question(3), question(0)),
                List.of(new FillBlank("Viele ___ sind verärgert.", "Kunden", "people who buy tickets"),
                        new FillBlank("Ein neues Ticket soll ___ werden.", "günstiger", "less expensive")));
    }
}
