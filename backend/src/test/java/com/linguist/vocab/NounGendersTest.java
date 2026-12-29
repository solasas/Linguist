package com.linguist.vocab;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verifyNoInteractions;
import static org.mockito.Mockito.when;

import java.util.Collection;
import java.util.List;
import java.util.Map;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvSource;

import com.linguist.ai.ReaderAiDtos.Example;
import com.linguist.ai.ReaderAiDtos.WordMeaning;
import com.linguist.vocab.VocabularyItemRepository.NounGender;

class NounGendersTest {

    static final Map<String, String> STORED = Map.of("land", "neuter", "kommission", "feminine", "école", "feminine",
            "artikel", "masculine", "monnaie", "feminine");

    final VocabularyItemRepository items = mock(VocabularyItemRepository.class);
    final NounGenders genders = new NounGenders(items);

    static WordMeaning meaning(String lemma, String partOfSpeech, String gender) {
        return new WordMeaning(lemma, partOfSpeech, gender, "x", List.of(), new Example("a", "b"), "A1", List.of(), "t", null);
    }

    @ParameterizedTest
    @CsvSource(nullValues = "-", value = {
            "de, Land, masculine, Land, neuter",                   // the model was wrong
            "de, der Artikel, masculine, Artikel, masculine",      // no "der der Artikel"
            "de, EU-Kommission, -, EU-Kommission, feminine",       // like its last part
            "de, Derby, neuter, Derby, -",                         // unknown: no gender rather than the model's guess
            "fr, l'école, masculine, école, feminine",
            "fr, porte-monnaie, masculine, porte-monnaie, -",      // not a rule in French (le porte-monnaie)
    })
    void theStoredGenderReplacesTheModels(String lang, String lemma, String guess, String shownLemma, String expected) {
        when(items.findNounGenders(eq(lang), any())).thenAnswer(call -> {
            Collection<String> asked = call.getArgument(1);
            return STORED.entrySet().stream().filter(e -> asked.contains(e.getKey())).map(NounGendersTest::row).toList();
        });
        WordMeaning shown = genders.apply(lang, meaning(lemma, "noun", guess));
        assertThat(shown.lemma()).isEqualTo(shownLemma);
        assertThat(shown.gender()).isEqualTo(expected);
        assertThat(shown.meaningInContext()).isEqualTo("x");
    }

    @Test
    void otherWordsHaveNoGenderAndAreNotLookedUp() {
        WordMeaning shown = genders.apply("de", meaning("die", "article", "feminine"));
        assertThat(shown.lemma()).isEqualTo("die");
        assertThat(shown.gender()).isNull();
        assertThat(genders.apply("de", null)).isNull();
        verifyNoInteractions(items);
    }

    static NounGender row(Map.Entry<String, String> entry) {
        return new NounGender() {
            @Override public String getLemma() { return entry.getKey(); }
            @Override public String getGender() { return entry.getValue(); }
        };
    }
}
