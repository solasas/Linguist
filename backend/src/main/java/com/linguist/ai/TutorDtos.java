package com.linguist.ai;

import java.util.List;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;

/** Structured tutor output (ChatClient .entity(TutorTurn.class)); validated, retried once if invalid. */
public final class TutorDtos {

    private TutorDtos() {}

    /** reply and followUp are in the target language; corrections refer to the learner's last message. */
    public record TutorTurn(
            @NotBlank String reply,
            @NotNull @Size(max = 10) List<@NotNull @Valid Correction> corrections,
            String followUp) {}

    /** original: the learner's words exactly as written; corrected: the fixed version. */
    public record Correction(
            @NotBlank String original,
            @NotBlank String corrected,
            @NotBlank String explanation,
            @NotNull MistakeCategory category) {}

    public enum MistakeCategory {
        GRAMMAR, VOCABULARY, SPELLING, WORD_ORDER, GENDER, CONJUGATION, PREPOSITION, PUNCTUATION, OTHER
    }
}
