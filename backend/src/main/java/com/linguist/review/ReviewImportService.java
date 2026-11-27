package com.linguist.review;

import java.util.ArrayList;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;

import org.springframework.stereotype.Service;

import com.linguist.config.InvalidRequestException;
import com.linguist.review.ReviewDtos.NoteCount;
import com.linguist.review.ReviewDtos.OperationStats;
import com.linguist.review.ReviewDtos.ReviewReport;

/** Reads a reviewed review.csv and reports error rates per operation and the most common notes (plain code). */
@Service
public class ReviewImportService {

    static final int TOP_NOTES = 10;
    static final Set<String> YES = Set.of("yes", "y", "ja", "j", "true", "1", "correct", "richtig", "ok", "✓", "x");
    static final Set<String> NO = Set.of("no", "n", "nein", "false", "0", "wrong", "incorrect", "falsch", "✗");

    public ReviewReport importCsv(String text) {
        List<List<String>> rows;
        try {
            rows = Csv.read(text);
        } catch (IllegalArgumentException ex) {
            throw new InvalidRequestException("The file is not valid CSV: " + ex.getMessage());
        }
        if (rows.isEmpty()) {
            throw new InvalidRequestException("The file is empty");
        }
        Map<String, Integer> col = new LinkedHashMap<>();
        List<String> header = rows.getFirst();
        for (int i = 0; i < header.size(); i++) {
            col.put(header.get(i).strip().toLowerCase(Locale.ROOT), i);
        }
        for (String required : List.of("id", "operation", "correct", "notes")) {
            if (!col.containsKey(required)) {
                throw new InvalidRequestException("Missing column '" + required + "'; expected " + ReviewDtos.COLUMNS);
            }
        }

        Map<String, int[]> perOperation = new TreeMap<>(); // operation -> {reviewed, incorrect}
        Map<String, Integer> notes = new LinkedHashMap<>();
        Map<String, String> noteText = new LinkedHashMap<>();
        List<String> invalid = new ArrayList<>();
        int total = 0;
        int unreviewed = 0;
        for (List<String> row : rows.subList(1, rows.size())) {
            if (row.stream().allMatch(String::isBlank)) continue;
            total++;
            String id = cell(row, col.get("id"));
            String operation = cell(row, col.get("operation"));
            String verdict = cell(row, col.get("correct")).toLowerCase(Locale.ROOT);
            String note = cell(row, col.get("notes"));
            if (!note.isBlank()) {
                String key = normalize(note);
                notes.merge(key, 1, Integer::sum);
                noteText.putIfAbsent(key, note.strip());
            }
            if (verdict.isBlank()) {
                unreviewed++;
            } else if (YES.contains(verdict) || NO.contains(verdict)) {
                int[] stats = perOperation.computeIfAbsent(operation.isBlank() ? "(none)" : operation, k -> new int[2]);
                stats[0]++;
                if (NO.contains(verdict)) stats[1]++;
            } else {
                invalid.add(id.isBlank() ? "row " + (total + 1) : id);
            }
        }

        List<OperationStats> operations = perOperation.entrySet().stream()
                .map(e -> new OperationStats(e.getKey(), e.getValue()[0], e.getValue()[1], rate(e.getValue()[1], e.getValue()[0])))
                .toList();
        int reviewed = operations.stream().mapToInt(OperationStats::reviewed).sum();
        int incorrect = operations.stream().mapToInt(OperationStats::incorrect).sum();
        List<NoteCount> common = notes.entrySet().stream()
                .sorted(Map.Entry.<String, Integer>comparingByValue(Comparator.reverseOrder()).thenComparing(Map.Entry.comparingByKey()))
                .limit(TOP_NOTES)
                .map(e -> new NoteCount(noteText.get(e.getKey()), e.getValue()))
                .toList();
        return new ReviewReport(total, reviewed, unreviewed, rate(incorrect, reviewed), operations, common, invalid);
    }

    private static String cell(List<String> row, int index) {
        return index < row.size() ? row.get(index).strip() : "";
    }

    /** Notes that differ only in case, spacing or final punctuation count as the same note. */
    static String normalize(String note) {
        return note.strip().toLowerCase(Locale.ROOT).replaceAll("\\s+", " ").replaceAll("[.!?…]+$", "");
    }

    private static Double rate(int incorrect, int reviewed) {
        return reviewed == 0 ? null : Math.round(incorrect * 10000.0 / reviewed) / 10000.0;
    }
}
