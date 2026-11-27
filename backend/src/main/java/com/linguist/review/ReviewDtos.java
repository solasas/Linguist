package com.linguist.review;

import java.util.List;

public final class ReviewDtos {

    private ReviewDtos() {}

    /** Column order of review.csv. The reviewer fills only "correct" and "notes". */
    public static final List<String> COLUMNS = List.of("id", "operation", "article", "input", "output", "correct", "notes");

    public static final String EXPLAIN_SENTENCE = "explain_sentence";
    public static final String LESSON = "lesson";

    /**
     * POST /api/admin/review-import. errorRate = incorrect / reviewed (null when nothing was reviewed);
     * unreviewed: rows with an empty "correct"; invalidRows: ids whose "correct" was not understood.
     */
    public record ReviewReport(int rows, int reviewed, int unreviewed, Double errorRate,
                               List<OperationStats> operations, List<NoteCount> commonNotes,
                               List<String> invalidRows) {}

    public record OperationStats(String operation, int reviewed, int incorrect, Double errorRate) {}

    public record NoteCount(String note, int count) {}
}
