package com.linguist.reader;

import java.time.Instant;
import java.util.List;

import jakarta.validation.Valid;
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
                              List<SentenceView> sentences, List<PreloadWord> preload) {}

    /** A word worth asking /word for before the learner taps it, most useful first. */
    public record PreloadWord(long sentenceId, String surfaceForm) {}

    public record SourceView(long id, String name) {}

    /**
     * newWords: words the learner will probably look up (TapPredictor, or KnownWords without a trained model), as character ranges into text (in text order). tooHard: has so many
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

    /** POST /api/articles/{id}/reading: sentences that were on screen in their original wording, and words tapped there. */
    public record ReadingRequest(@NotNull @Size(max = 500) List<@NotNull @Positive Long> seenSentenceIds,
                                 @NotNull @Size(max = 100) List<@NotNull @Valid WordTap> taps) {}

    public record WordTap(@NotNull @Positive Long sentenceId, @NotBlank @Size(max = 100) String surfaceForm) {}

    /** POST /api/articles/{id}/explain-sentence */
    public record ExplainSentenceRequest(@NotNull @Positive Long sentenceId) {}

    /** POST /api/articles/{id}/word: surfaceForm is the word as written in the sentence, or in its easier version when
     * easierKey is given. */
    public record WordRequest(@NotBlank @Size(max = 100) String surfaceForm, @NotNull @Positive Long sentenceId,
                              @Pattern(regexp = "[0-9a-f]{64}") String easierKey) {}
}
