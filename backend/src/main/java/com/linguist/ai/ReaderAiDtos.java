package com.linguist.ai;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.validation.Valid;
import jakarta.validation.constraints.AssertTrue;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;

/**
 * Structured LLM output for the reader (filled by ChatClient .entity(...)) and returned to clients as is.
 * Every result is checked with Bean Validation; an invalid one is requested again once.
 */
public final class ReaderAiDtos {

    private ReaderAiDtos() {}

    /** grammarNote may be null when the sentence has no pattern worth explaining. */
    public record SentenceExplanation(
            @NotBlank String translation,
            @NotBlank String explanation,
            @NotNull @Size(max = 12) List<@NotNull @Valid KeyWord> keyWords,
            @Valid GrammarNote grammarNote) {}

    public record KeyWord(
            @NotBlank String word,
            @NotBlank String lemma,
            @NotBlank String meaning,
            String note) {}

    public record GrammarNote(
            @NotBlank String pattern,
            @NotBlank String explanation,
            @NotBlank String exampleFromSentence) {}

    /**
     * gender: the model's guess, replaced by the pipeline's before it is served (NounGenders); null when that is
     * not known or the word has none. parts: the word split into meaningful pieces with their
     * meanings (empty when it does not split); sentenceTranslation: the tapped sentence translated; tip: a short
     * memory hint (may be null). Meanings stored before parts, sentenceTranslation and tip existed have them null.
     */
    public record WordMeaning(
            @NotBlank String lemma,
            @NotBlank String partOfSpeech,
            String gender,
            @NotBlank String meaningInContext,
            @NotNull @Size(max = 10) List<@NotBlank String> otherMeanings,
            @NotNull @Valid Example example,
            @NotNull @Pattern(regexp = "^(A1|A2|B1|B2|C1|C2)$") String cefrLevel,
            @Size(max = 6) List<@NotNull @Valid WordPart> parts,
            String sentenceTranslation,
            @Size(max = 200) String tip) {

        /**
         * parts and sentenceTranslation are required in a newly generated meaning, but optional in the API
         * (meanings saved before they existed have none), so they are checked here rather than with @NotNull.
         */
        @JsonIgnore
        @AssertTrue(message = "parts and sentenceTranslation are required")
        public boolean isComplete() {
            return parts != null && sentenceTranslation != null && !sentenceTranslation.isBlank();
        }

        public WordMeaning withLemmaAndGender(String lemma, String gender) {
            return new WordMeaning(lemma, partOfSpeech, gender, meaningInContext, otherMeanings, example, cefrLevel,
                    parts, sentenceTranslation, tip);
        }
    }

    /** One piece of a word, e.g. "Haus" = "house". */
    public record WordPart(@NotBlank String text, @NotBlank String meaning) {}

    /** A new example sentence in the target language with its translation. */
    public record Example(@NotBlank String sentence, @NotBlank String translation) {}

    public record ArticleSummary(@NotBlank String summary, @NotBlank String simplifiedVersion) {}
}
