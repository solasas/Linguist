package com.linguist.vocab;

import java.util.Collection;
import java.util.List;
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

    /** The genders the pipeline is sure about; lemmas in lower case. */
    @Query(value = """
            SELECT lemma AS "lemma", gender AS "gender" FROM vocabulary_items
            WHERE lang = :lang AND pos = 'NOUN' AND gender IS NOT NULL AND lemma IN (:lemmas)
            """, nativeQuery = true)
    List<NounGender> findNounGenders(@Param("lang") String lang, @Param("lemmas") Collection<String> lemmas);

    interface NounGender {
        String getLemma();
        String getGender();
    }
}
