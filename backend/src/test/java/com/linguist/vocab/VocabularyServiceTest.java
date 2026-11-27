package com.linguist.vocab;

import static org.assertj.core.api.Assertions.assertThat;

import org.junit.jupiter.api.Test;

class VocabularyServiceTest {

    @Test
    void lessonLemmasAlsoTryTheirLastWord() {
        assertThat(VocabularyService.lemmaCandidates(" Kunde ")).containsExactly("Kunde");
        assertThat(VocabularyService.lemmaCandidates("der Preis")).containsExactly("der Preis", "Preis");
        assertThat(VocabularyService.lemmaCandidates("sich freuen")).containsExactly("sich freuen", "freuen");
    }
}
