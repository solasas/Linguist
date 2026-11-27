package com.linguist.review;

import java.util.ArrayList;
import java.util.List;

/**
 * Minimal RFC 4180 CSV (plain code, no library): fields with the delimiter, quotes or line breaks are quoted,
 * quotes are doubled. The reader accepts "," or ";" (spreadsheet apps in German locales save with ";"),
 * quoted multi-line fields, CRLF or LF, and a UTF-8 byte-order mark.
 */
public final class Csv {

    public static final String BOM = "﻿";

    private Csv() {}

    public static String write(List<List<String>> rows) {
        StringBuilder out = new StringBuilder(BOM); // so spreadsheet apps read UTF-8 (umlauts)
        for (List<String> row : rows) {
            for (int i = 0; i < row.size(); i++) {
                if (i > 0) out.append(',');
                out.append(field(row.get(i), ','));
            }
            out.append("\r\n");
        }
        return out.toString();
    }

    static String field(String value, char delimiter) {
        String v = value == null ? "" : value;
        if (v.indexOf(delimiter) >= 0 || v.indexOf('"') >= 0 || v.indexOf('\n') >= 0 || v.indexOf('\r') >= 0) {
            return '"' + v.replace("\"", "\"\"") + '"';
        }
        return v;
    }

    /** Parses the whole text; the delimiter is whichever of ',' and ';' appears more often in the first line. */
    public static List<List<String>> read(String text) {
        String s = text.startsWith(BOM) ? text.substring(1) : text;
        char delimiter = delimiter(s);
        List<List<String>> rows = new ArrayList<>();
        List<String> row = new ArrayList<>();
        StringBuilder field = new StringBuilder();
        boolean quoted = false;
        boolean any = false; // anything on the current row
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (quoted) {
                if (c == '"') {
                    if (i + 1 < s.length() && s.charAt(i + 1) == '"') {
                        field.append('"');
                        i++;
                    } else {
                        quoted = false;
                    }
                } else {
                    field.append(c);
                }
            } else if (c == '"') {
                quoted = true;
                any = true;
            } else if (c == delimiter) {
                row.add(field.toString());
                field.setLength(0);
                any = true;
            } else if (c == '\n' || c == '\r') {
                if (c == '\r' && i + 1 < s.length() && s.charAt(i + 1) == '\n') i++;
                if (any || field.length() > 0) {
                    row.add(field.toString());
                    rows.add(row);
                }
                row = new ArrayList<>();
                field.setLength(0);
                any = false;
            } else {
                field.append(c);
                any = true;
            }
        }
        if (quoted) {
            throw new IllegalArgumentException("CSV ends inside a quoted field");
        }
        if (any || field.length() > 0) {
            row.add(field.toString());
            rows.add(row);
        }
        return rows;
    }

    private static char delimiter(String s) {
        int end = s.indexOf('\n');
        String first = end < 0 ? s : s.substring(0, end);
        long commas = first.chars().filter(c -> c == ',').count();
        long semicolons = first.chars().filter(c -> c == ';').count();
        return semicolons > commas ? ';' : ',';
    }
}
