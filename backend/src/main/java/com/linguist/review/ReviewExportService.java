package com.linguist.review;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.Semaphore;
import java.util.function.Supplier;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;

import com.linguist.ai.ExplainService;
import com.linguist.ai.ExplainService.Learner;
import com.linguist.ai.LessonDtos.FillBlank;
import com.linguist.ai.LessonDtos.Lesson;
import com.linguist.ai.LessonDtos.Question;
import com.linguist.ai.LessonDtos.VocabItem;
import com.linguist.ai.ReaderAiDtos.KeyWord;
import com.linguist.ai.ReaderAiDtos.SentenceExplanation;
import com.linguist.config.InvalidRequestException;
import com.linguist.content.ContentItem;
import com.linguist.content.ContentSentence;
import com.linguist.content.ContentSentenceRepository;
import com.linguist.lesson.LessonService;
import com.linguist.reader.ReaderService;

/**
 * Builds review.csv: for the newest READY articles in a language, 3 sentence explanations (sentences at 1/4, 1/2
 * and 3/4 of the article; answered from llm_cache when already generated) and 1 lesson (generated, not stored).
 * Items are generated with a few calls in parallel; a failed item gets a "GENERATION FAILED" row instead of
 * failing the whole export.
 */
@Service
public class ReviewExportService {

    private static final Logger log = LoggerFactory.getLogger(ReviewExportService.class);

    static final int SENTENCES_PER_ARTICLE = 3;
    static final int MAX_ARTICLES = 20;
    static final int PARALLEL_CALLS = 4;

    private final JdbcTemplate jdbc;
    private final ReaderService reader;
    private final ContentSentenceRepository sentences;
    private final ExplainService explain;
    private final LessonService lessons;

    public ReviewExportService(JdbcTemplate jdbc, ReaderService reader, ContentSentenceRepository sentences,
                               ExplainService explain, LessonService lessons) {
        this.jdbc = jdbc;
        this.reader = reader;
        this.sentences = sentences;
        this.explain = explain;
        this.lessons = lessons;
    }

    /** The CSV text. lang: articles' language; explanationLanguage: language of the explanations. */
    public String export(String lang, String explanationLanguage, int count) {
        if (count < 1 || count > MAX_ARTICLES) {
            throw new InvalidRequestException("count must be between 1 and " + MAX_ARTICLES);
        }
        List<Long> ids = jdbc.queryForList("""
                SELECT c.id FROM content_items c
                WHERE c.status = 'READY' AND c.original_lang = ?
                  AND (SELECT count(*) FROM content_sentences s WHERE s.content_item_id = c.id) >= ?
                ORDER BY c.published_at DESC NULLS LAST, c.id DESC LIMIT ?
                """, Long.class, lang, SENTENCES_PER_ARTICLE, count);
        if (ids.isEmpty()) {
            throw new InvalidRequestException("No READY articles in '" + lang + "' to review");
        }

        List<Item> items = new ArrayList<>();
        for (long id : ids) {
            ContentItem article = reader.readable(id);
            Learner learner = new Learner(explanationLanguage,
                    article.getCefrEstimate() != null ? article.getCefrEstimate() : ReaderService.DEFAULT_LEVEL);
            String label = article.getTitle() + " (#" + id + ", " + article.getCefrEstimate() + ") " + article.getUrl();
            List<ContentSentence> all = sentences.findByContentItemIdOrderByPositionAsc(id);
            for (int index : sentenceIndexes(all.size())) {
                ContentSentence s = all.get(index);
                String previous = index > 0 ? all.get(index - 1).getText() : "";
                String next = index < all.size() - 1 ? all.get(index + 1).getText() : "";
                items.add(new Item(ReviewDtos.EXPLAIN_SENTENCE, label, s.getText(), () -> render(
                        explain.explainSentence(new ExplainService.SentenceInput(id, lang, s.getId(), s.getText(),
                                previous, next), learner))));
            }
            items.add(new Item(ReviewDtos.LESSON, label, "The whole article (" + all.size() + " sentences)",
                    () -> render(lessons.generate(article, learner).lesson())));
        }

        List<String> outputs = generate(items);
        List<List<String>> rows = new ArrayList<>();
        rows.add(ReviewDtos.COLUMNS);
        for (int i = 0; i < items.size(); i++) {
            Item item = items.get(i);
            rows.add(List.of(String.valueOf(i + 1), item.operation(), item.article(), item.input(), outputs.get(i), "", ""));
        }
        return Csv.write(rows);
    }

    /** Sentences at 1/4, 1/2 and 3/4 of the article (distinct). */
    static List<Integer> sentenceIndexes(int sentenceCount) {
        List<Integer> picks = new ArrayList<>();
        for (int i = 1; i <= SENTENCES_PER_ARTICLE; i++) {
            int index = Math.min(sentenceCount - 1, sentenceCount * i / (SENTENCES_PER_ARTICLE + 1));
            while (picks.contains(index) && index + 1 < sentenceCount) index++;
            if (!picks.contains(index)) picks.add(index);
        }
        return picks;
    }

    private record Item(String operation, String article, String input, Supplier<String> output) {}

    private List<String> generate(List<Item> items) {
        Semaphore permits = new Semaphore(PARALLEL_CALLS);
        try (ExecutorService pool = Executors.newVirtualThreadPerTaskExecutor()) {
            List<Future<String>> futures = new ArrayList<>();
            for (Item item : items) {
                futures.add(pool.submit(() -> {
                    permits.acquire();
                    try {
                        return item.output().get();
                    } catch (RuntimeException ex) {
                        log.warn("Review export: {} failed for {}: {}", item.operation(), item.article(), ex.getMessage());
                        return "GENERATION FAILED: " + ex.getMessage();
                    } finally {
                        permits.release();
                    }
                }));
            }
            List<String> outputs = new ArrayList<>();
            for (Future<String> f : futures) {
                outputs.add(f.get());
            }
            return outputs;
        } catch (Exception ex) {
            throw new IllegalStateException("Review export was interrupted", ex);
        }
    }

    static String render(SentenceExplanation e) {
        StringBuilder out = new StringBuilder();
        out.append("Translation: ").append(e.translation()).append('\n');
        out.append("Explanation: ").append(e.explanation()).append('\n');
        for (KeyWord k : e.keyWords()) {
            out.append("Key word: ").append(k.word()).append(" (").append(k.lemma()).append("): ").append(k.meaning());
            if (k.note() != null && !k.note().isBlank()) out.append(" — ").append(k.note());
            out.append('\n');
        }
        if (e.grammarNote() != null) {
            out.append("Grammar: ").append(e.grammarNote().pattern()).append(" — ").append(e.grammarNote().explanation())
                    .append(" Example: ").append(e.grammarNote().exampleFromSentence()).append('\n');
        }
        return out.toString().strip();
    }

    /** The whole lesson with its answers, so the reviewer can check them. */
    static String render(Lesson l) {
        StringBuilder out = new StringBuilder("VOCABULARY\n");
        for (VocabItem v : l.vocabulary()) {
            out.append("- ").append(v.lemma()).append(": ").append(v.meaning())
                    .append(" | ").append(v.sentenceFromArticle()).append('\n');
        }
        if (l.grammar() != null) {
            out.append("GRAMMAR\n").append(l.grammar().pattern()).append(" — ").append(l.grammar().explanation())
                    .append(" Example: ").append(l.grammar().exampleFromSentence()).append('\n');
        }
        out.append("QUESTIONS\n");
        int n = 1;
        for (Question q : l.questions()) {
            out.append(n++).append(". ").append(q.question()).append('\n');
            for (int i = 0; i < q.options().size(); i++) {
                out.append("   ").append(i == q.correctIndex() ? "[x] " : "[ ] ").append(q.options().get(i)).append('\n');
            }
            out.append("   Why: ").append(q.explanation()).append('\n');
        }
        out.append("FILL IN THE BLANK\n");
        for (FillBlank f : l.fillInBlank()) {
            out.append("- ").append(f.sentenceWithBlank()).append(" → ").append(f.answer());
            if (f.hint() != null && !f.hint().isBlank()) out.append(" (hint: ").append(f.hint()).append(')');
            out.append('\n');
        }
        return out.toString().strip();
    }
}
