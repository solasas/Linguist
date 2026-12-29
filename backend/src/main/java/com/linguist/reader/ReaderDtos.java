package com.linguist.reader;

import java.time.Instant;
import java.util.List;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Positive;
import jakarta.validation.constraints.Size;

public final class ReaderDtos {

    private ReaderDtos() {}

    /** GET /api/articles/{id}. language is the article's BCP 47 tag. */
    public record ArticleView(long id, String title, String url, String language, SourceView source,
                              Instant publishedAt, String cefrEstimate, int readingMinutes,
                              List<SentenceView> sentences) {}

    public record SourceView(long id, String name) {}

    /**
     * newWords: words probably new to the learner, as character ranges into text (in text order). tooHard: has so many
     * that POST /api/articles/{id}/easier should be asked for an easier version.
     */
    public record SentenceView(long id, int position, String text, List<WordSpan> newWords, boolean tooHard) {}

    /** POST /api/articles/{id}/easier */
    public record EasierRequest(@NotNull @Size(min = 1, max = 6) List<@NotNull @Positive Long> sentenceIds) {}

    /** Only sentences with a good easier version; for the others the original stays. */
    public record EasierView(List<EasierSentenceView> sentences) {}

    /** easierKey: send it with a word of this text to /word and /api/vocabulary. */
    public record EasierSentenceView(long sentenceId, String text, List<WordSpan> newWords, String easierKey) {}

    /** [start, end) character offsets into the sentence text. */
    public record WordSpan(int start, int end) {}

    /** POST /api/articles/{id}/explain-sentence */
    public record ExplainSentenceRequest(@NotNull @Positive Long sentenceId) {}

    /** POST /api/articles/{id}/word: surfaceForm is the word as written in the sentence, or in its easier version when
     * easierKey is given. */
    public record WordRequest(@NotBlank @Size(max = 100) String surfaceForm, @NotNull @Positive Long sentenceId,
                              @Pattern(regexp = "[0-9a-f]{64}") String easierKey) {}
}
