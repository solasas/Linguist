package com.linguist.profile;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import org.springframework.data.jpa.repository.JpaRepository;

public interface LearnerLanguageRepository extends JpaRepository<LearnerLanguage, Long> {

    Optional<LearnerLanguage> findByUserIdAndTargetLang(UUID userId, String targetLang);

    List<LearnerLanguage> findByUserIdOrderByCreatedAtAsc(UUID userId);

    Optional<LearnerLanguage> findByIdAndUserId(Long id, UUID userId);
}
