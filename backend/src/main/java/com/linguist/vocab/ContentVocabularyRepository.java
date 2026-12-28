package com.linguist.vocab;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface ContentVocabularyRepository extends JpaRepository<ContentVocabulary, Long> {

    List<ContentVocabulary> findBySentenceIdOrderByCharStartAsc(Long sentenceId);

    /** The article's vocabulary (one row per item, at its first occurrence), in reading order. */
    @Query(value = """
            SELECT v.lemma AS "lemma", v.pos AS "pos", cv.surface_form AS "surfaceForm",
                   v.frequency_rank AS "frequencyRank"
            FROM (SELECT DISTINCT ON (vocabulary_item_id) * FROM content_vocabulary
                  WHERE content_item_id = :contentItemId ORDER BY vocabulary_item_id, id) cv
            JOIN vocabulary_items v ON v.id = cv.vocabulary_item_id
            ORDER BY cv.id
            """, nativeQuery = true)
    List<ArticleWord> findArticleWords(@Param("contentItemId") long contentItemId);

    /** frequencyRank: 1 = most frequent; null = outside wordfreq's ranked list (rare). */
    interface ArticleWord {
        String getLemma();
        String getPos();
        String getSurfaceForm();
        Integer getFrequencyRank();
    }

    /** The vocabulary item the pipeline linked to this word form in the article (first match), if any. */
    @Query(value = """
            SELECT cv.vocabulary_item_id FROM content_vocabulary cv
            WHERE cv.content_item_id = :contentItemId AND lower(cv.surface_form) = lower(:surfaceForm)
            ORDER BY cv.id LIMIT 1
            """, nativeQuery = true)
    Optional<Long> findItemIdBySurfaceForm(@Param("contentItemId") long contentItemId,
                                           @Param("surfaceForm") String surfaceForm);

    /** Where the pipeline linked this vocabulary item in the article (its first occurrence), if it did. */
    @Query(value = """
            SELECT cv.sentence_id AS "sentenceId", cv.surface_form AS "surfaceForm" FROM content_vocabulary cv
            WHERE cv.content_item_id = :contentItemId AND cv.vocabulary_item_id = :itemId
            ORDER BY cv.id LIMIT 1
            """, nativeQuery = true)
    Optional<Occurrence> findOccurrence(@Param("contentItemId") long contentItemId, @Param("itemId") long itemId);

    interface Occurrence {
        Long getSentenceId();
        String getSurfaceForm();
    }
}
