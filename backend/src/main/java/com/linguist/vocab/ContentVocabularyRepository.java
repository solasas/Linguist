package com.linguist.vocab;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface ContentVocabularyRepository extends JpaRepository<ContentVocabulary, Long> {

    List<ContentVocabulary> findBySentenceIdOrderByCharStartAsc(Long sentenceId);

    /** The article's vocabulary (one row per item, as stored by /pipeline), in reading order. */
    @Query(value = """
            SELECT v.lemma AS "lemma", v.pos AS "pos", cv.surface_form AS "surfaceForm",
                   v.frequency_rank AS "frequencyRank"
            FROM content_vocabulary cv JOIN vocabulary_items v ON v.id = cv.vocabulary_item_id
            WHERE cv.content_item_id = :contentItemId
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
}
