package com.linguist.reader;

import java.time.Instant;
import java.util.List;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
import jakarta.validation.constraints.Size;

public final class ReaderDtos {

    private ReaderDtos() {}

    /** GET /api/articles/{id}. language is the article's BCP 47 tag. */
    public record ArticleView(long id, String title, String url, String language, SourceView source,
                              Instant publishedAt, String cefrEstimate, List<SentenceView> sentences) {}

    public record SourceView(long id, String name) {}

    /** newWords: words probably new to the learner, as character ranges into text (in text order). */
    public record SentenceView(long id, int position, String text, List<WordSpan> newWords) {}

    /** [start, end) character offsets into the sentence text. */
    public record WordSpan(int start, int end) {}

    /** POST /api/articles/{id}/explain-sentence */
    public record ExplainSentenceRequest(@NotNull @Positive Long sentenceId) {}

    /** POST /api/articles/{id}/word: surfaceForm is the word as written in the sentence. */
    public record WordRequest(@NotBlank @Size(max = 100) String surfaceForm, @NotNull @Positive Long sentenceId) {}
}
