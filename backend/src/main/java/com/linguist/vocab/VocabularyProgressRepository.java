package com.linguist.vocab;

import java.time.Instant;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

import org.springframework.data.jpa.repository.JpaRepository;

public interface VocabularyProgressRepository extends JpaRepository<VocabularyProgress, Long> {

    Optional<VocabularyProgress> findByUserIdAndVocabularyItemId(UUID userId, Long vocabularyItemId);

    List<VocabularyProgress> findByUserIdAndDueAtLessThanEqualOrderByDueAtAsc(UUID userId, Instant now);
}
