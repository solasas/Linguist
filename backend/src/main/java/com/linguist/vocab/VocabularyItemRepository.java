package com.linguist.vocab;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

public interface VocabularyItemRepository extends JpaRepository<VocabularyItem, Long> {

    Optional<VocabularyItem> findByLangAndLemmaAndPos(String lang, String lemma, String pos);
}
