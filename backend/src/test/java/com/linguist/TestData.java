package com.linguist;

import java.util.Arrays;

import org.springframework.jdbc.core.JdbcTemplate;

/** Inserts what /pipeline would write: articles, sentences and vector_store chunks. */
public final class TestData {

    public static final String EMBEDDING_MODEL = "nvidia/nemotron-3.5-embed-1b";

    private TestData() {}

    /** A 1024-dim unit vector along axis i (cosine similarity 1 with itself, 0 with other axes). */
    public static float[] axis(int i) {
        float[] v = new float[1024];
        v[i] = 1f;
        return v;
    }

    public static String literal(float[] v) {
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < v.length; i++) {
            sb.append(i == 0 ? "" : ",").append(v[i]);
        }
        return sb.append(']').toString();
    }

    public static long source(JdbcTemplate jdbc, String lang) {
        return jdbc.queryForObject("INSERT INTO sources (name, feed_url, lang) VALUES ('Test', ?, ?) RETURNING id",
                Long.class, "https://test.example/" + lang + "/rss", lang);
    }

    /** publishedAgo: a Postgres interval such as '1 day'. Sentences are split after each ". ". */
    public static long article(JdbcTemplate jdbc, long sourceId, String lang, String title, String cefr,
                               String status, String publishedAgo, String text) {
        long id = jdbc.queryForObject("""
                INSERT INTO content_items (source_id, url, title, original_lang, published_at, clean_text,
                                           content_hash, cefr_estimate, status)
                VALUES (?, ?, ?, ?, now() - CAST(? AS interval), ?, ?, ?, ?) RETURNING id
                """, Long.class, sourceId, "https://test.example/" + title.hashCode(), title, lang, publishedAgo,
                text, String.format("%064x", (long) (title + text).hashCode() & 0xffffffffL), cefr, status);
        String[] sentences = text.split("(?<=\\.) ");
        for (int i = 0; i < sentences.length; i++) {
            jdbc.update("INSERT INTO content_sentences (content_item_id, position, text, char_start, char_end) "
                    + "VALUES (?, ?, ?, 0, ?)", id, i, sentences[i], sentences[i].length());
        }
        return id;
    }

    public static void chunk(JdbcTemplate jdbc, long articleId, String lang, String cefr, float[] vector) {
        jdbc.update("""
                INSERT INTO vector_store (id, content, metadata, embedding)
                VALUES (gen_random_uuid(), 'chunk', CAST(? AS json), CAST(? AS vector))
                """, """
                {"content_item_id": %d, "lang": "%s", "cefr": "%s", "position": 0, "first_sentence_id": 1,
                 "embedding_model": "%s"}""".formatted(articleId, lang, cefr, EMBEDDING_MODEL), literal(vector));
    }

    public static float[] filled(float value) {
        float[] v = new float[1024];
        Arrays.fill(v, value);
        return v;
    }

    /**
     * Stores a word occurrence like the pipeline does: the vocabulary item (lemma, pos, frequency rank; null =
     * unranked) and where surfaceForm first occurs in the article's sentence at position. Returns the item id.
     */
    public static long word(JdbcTemplate jdbc, long articleId, int position, String lemma, String pos, Integer rank,
                            String surfaceForm) {
        Long item = jdbc.queryForObject("""
                INSERT INTO vocabulary_items (lang, lemma, pos, frequency_rank)
                SELECT original_lang, ?, ?, ? FROM content_items WHERE id = ?
                ON CONFLICT (lang, lemma, pos) DO UPDATE SET frequency_rank = EXCLUDED.frequency_rank
                RETURNING id""", Long.class, lemma, pos, rank, articleId);
        var sentence = jdbc.queryForMap("SELECT id, text FROM content_sentences WHERE content_item_id = ? AND position = ?",
                articleId, position);
        int start = ((String) sentence.get("text")).indexOf(surfaceForm);
        jdbc.update("""
                INSERT INTO content_vocabulary (content_item_id, vocabulary_item_id, sentence_id, surface_form, char_start, char_end)
                VALUES (?, ?, ?, ?, ?, ?)""", articleId, item, sentence.get("id"), surfaceForm, start,
                start + surfaceForm.length());
        return item;
    }
}
