package com.linguist.review;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

import java.util.List;

import org.junit.jupiter.api.Test;

import com.linguist.config.InvalidRequestException;
import com.linguist.review.ReviewDtos.NoteCount;
import com.linguist.review.ReviewDtos.OperationStats;

class ReviewImportServiceTest {

    final ReviewImportService importer = new ReviewImportService();

    static String csv(String... rows) {
        return Csv.write(java.util.stream.Stream.concat(java.util.stream.Stream.of(ReviewDtos.COLUMNS),
                java.util.Arrays.stream(rows).map(r -> List.of(r.split("\\|", -1)))).toList());
    }

    @Test
    void errorRatePerOperationAndMostCommonNotes() {
        var report = importer.importCsv(csv(
                "1|explain_sentence|A|in|out|yes|",
                "2|explain_sentence|A|in|out|no|Wrong translation.",
                "3|explain_sentence|A|in|out|ja|",
                "4|explain_sentence|A|in|out|nein|wrong translation",
                "5|lesson|A|in|out|no|  Wrong   translation!",
                "6|lesson|A|in|out|y|Question 3 has two right answers",
                "7|lesson|A|in|out||",
                "8|lesson|A|in|out|maybe|"));

        assertThat(report.rows()).isEqualTo(8);
        assertThat(report.reviewed()).isEqualTo(6);
        assertThat(report.unreviewed()).isEqualTo(1);
        assertThat(report.invalidRows()).containsExactly("8");
        assertThat(report.errorRate()).isEqualTo(0.5);
        assertThat(report.operations()).containsExactly(
                new OperationStats("explain_sentence", 4, 2, 0.5),
                new OperationStats("lesson", 2, 1, 0.5));
        assertThat(report.commonNotes()).first().isEqualTo(new NoteCount("Wrong translation.", 3));
        assertThat(report.commonNotes()).extracting(NoteCount::note).contains("Question 3 has two right answers");
    }

    @Test
    void acceptsTheReviewersSpreadsheetAsSavedInGerman() {
        String text = "﻿id;operation;article;input;output;correct;notes\r\n1;lesson;A;in;out;Ja;\r\n";
        var report = importer.importCsv(text);
        assertThat(report.reviewed()).isEqualTo(1);
        assertThat(report.errorRate()).isEqualTo(0.0);
    }

    @Test
    void nothingReviewedHasNoRateAndBadFilesAreRejected() {
        assertThat(importer.importCsv(csv("1|lesson|A|in|out||")).errorRate()).isNull();
        assertThatThrownBy(() -> importer.importCsv("id,output\n1,x")).isInstanceOf(InvalidRequestException.class)
                .hasMessageContaining("operation");
        assertThatThrownBy(() -> importer.importCsv("")).isInstanceOf(InvalidRequestException.class);
        assertThatThrownBy(() -> importer.importCsv("id,\"op")).isInstanceOf(InvalidRequestException.class);
    }

    @Test
    void picksSentencesAcrossTheArticle() {
        assertThat(ReviewExportService.sentenceIndexes(8)).containsExactly(2, 4, 6);
        assertThat(ReviewExportService.sentenceIndexes(3)).containsExactly(0, 1, 2);
        assertThat(ReviewExportService.sentenceIndexes(4)).containsExactly(1, 2, 3);
    }
}
