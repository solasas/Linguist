package com.linguist.vocab;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface VocabularyItemRepository extends JpaRepository<VocabularyItem, Long> {

    Optional<VocabularyItem> findByLangAndLemmaAndPos(String lang, String lemma, String pos);

    /** Pipeline lemmas are lower-case; with several parts of speech the most frequent entry wins. */
    @Query(value = """
            SELECT * FROM vocabulary_items WHERE lang = :lang AND lemma = lower(:lemma)
            ORDER BY frequency_rank NULLS LAST, id LIMIT 1
            """, nativeQuery = true)
    Optional<VocabularyItem> findByLangAndLemma(@Param("lang") String lang, @Param("lemma") String lemma);
}
