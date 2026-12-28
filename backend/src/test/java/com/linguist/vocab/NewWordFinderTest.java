package com.linguist.vocab;

import static org.assertj.core.api.Assertions.assertThat;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

import org.junit.jupiter.api.Test;

class NewWordFinderTest {

    static boolean name(String language, String text, String word) {
        Matcher m = Pattern.compile(word).matcher(text);
        m.find();
        return NewWordFinder.looksLikeName(language, text, m.toMatchResult());
    }

    @Test
    void capitalsInsideASentenceAreNamesExceptInGerman() {
        assertThat(name("fr", "La France écoute Poutine.", "Poutine")).isTrue();
        assertThat(name("fr", "Il part. Demain il revient.", "Demain")).isFalse();
        assertThat(name("fr", "Demain il part.", "Demain")).isFalse();
        assertThat(name("de", "Er kauft ein Schiff.", "Schiff")).isFalse();
        assertThat(name("hi", "यह घर है", "घर")).isFalse();
    }

    @Test
    void hindiWordsKeepTheirVowelSignsAndLoseTheDanda() {
        assertThat(NewWordFinder.words("यह किताब है।")).containsExactlyInAnyOrder("यह", "किताब", "है");
    }
}
