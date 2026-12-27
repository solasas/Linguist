package com.linguist.vocab;

import java.time.Instant;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface VocabularyProgressRepository extends JpaRepository<VocabularyProgress, Long> {

    Optional<VocabularyProgress> findByUserIdAndVocabularyItemId(UUID userId, Long vocabularyItemId);

    List<VocabularyProgress> findByUserIdAndDueAtLessThanEqualOrderByDueAtAsc(UUID userId, Instant now);

    Optional<VocabularyProgress> findByIdAndUserId(Long id, UUID userId);

    /** ALL: newest first; DUE: due now, most overdue first. */
    @Query(value = """
            SELECT p.id AS "id", p.vocabulary_item_id AS "vocabularyItemId", v.lang AS "language",
                   v.lemma AS "lemma", v.pos AS "partOfSpeech", p.surface_form AS "surfaceForm",
                   p.source_content_item_id AS "sourceContentItemId", c.title AS "sourceTitle",
                   p.source_sentence_id AS "sentenceId",
                   s.text AS "sentence", p.meaning_cache_key AS "meaningCacheKey", p.meaning AS "meaningText", p.ease AS "ease",
                   p.interval_days AS "intervalDays", p.repetitions AS "repetitions", p.due_at AS "dueAt",
                   p.last_reviewed_at AS "lastReviewedAt", p.created_at AS "savedAt"
            FROM vocabulary_progress p
            JOIN vocabulary_items v ON v.id = p.vocabulary_item_id
            LEFT JOIN content_sentences s ON s.id = p.source_sentence_id
            LEFT JOIN content_items c ON c.id = p.source_content_item_id
            WHERE p.user_id = :userId AND (:dueOnly = false OR p.due_at <= :now)
              AND (CAST(:lang AS varchar) IS NULL OR v.lang = :lang)
            ORDER BY CASE WHEN :dueOnly THEN p.due_at END ASC, p.id DESC
            """, nativeQuery = true)
    List<SavedWordRow> findWords(@Param("userId") UUID userId, @Param("dueOnly") boolean dueOnly, @Param("lang") String lang,
                                 @Param("now") Instant now);

    @Query(value = """
            SELECT count(*) FROM vocabulary_progress p JOIN vocabulary_items v ON v.id = p.vocabulary_item_id
            WHERE p.user_id = :userId AND p.due_at <= :now AND (CAST(:lang AS varchar) IS NULL OR v.lang = :lang)
            """, nativeQuery = true)
    long countDue(@Param("userId") UUID userId, @Param("lang") String lang, @Param("now") Instant now);

    interface SavedWordRow {
        Long getId();
        Long getVocabularyItemId();
        String getLanguage();
        String getLemma();
        String getPartOfSpeech();
        String getSurfaceForm();
        Long getSourceContentItemId();
        String getSourceTitle();
        Long getSentenceId();
        String getSentence();
        String getMeaningCacheKey();
        String getMeaningText();
        Float getEase();
        Integer getIntervalDays();
        Integer getRepetitions();
        Instant getDueAt();
        Instant getLastReviewedAt();
        Instant getSavedAt();
    }
}
