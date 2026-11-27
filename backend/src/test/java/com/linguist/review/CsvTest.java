package com.linguist.review;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

import java.util.List;

import org.junit.jupiter.api.Test;

class CsvTest {

    @Test
    void roundTripsCommasQuotesLineBreaksAndUmlauts() {
        List<List<String>> rows = List.of(
                List.of("id", "output", "notes"),
                List.of("1", "Translation: \"Prices\", rise.\nKey word: Größe", ""),
                List.of("2", "plain", "a;b"));
        String csv = Csv.write(rows);
        assertThat(csv).startsWith(Csv.BOM);
        assertThat(Csv.read(csv)).isEqualTo(rows);
    }

    @Test
    void readsSemicolonFilesFromGermanSpreadsheetsAndLf() {
        String text = "id;operation;correct;notes\n1;lesson;ja;\"Frage 2, falsche Antwort\"\n2;lesson;nein;\n";
        assertThat(Csv.read(text)).containsExactly(
                List.of("id", "operation", "correct", "notes"),
                List.of("1", "lesson", "ja", "Frage 2, falsche Antwort"),
                List.of("2", "lesson", "nein", ""));
    }

    @Test
    void skipsBlankLinesAndRejectsAnUnclosedQuote() {
        assertThat(Csv.read("a,b\r\n\r\n1,2")).containsExactly(List.of("a", "b"), List.of("1", "2"));
        assertThatThrownBy(() -> Csv.read("a,\"b\n1,2")).isInstanceOf(IllegalArgumentException.class);
    }
}
