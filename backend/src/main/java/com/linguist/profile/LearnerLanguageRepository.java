package com.linguist.profile;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface LearnerLanguageRepository extends JpaRepository<LearnerLanguage, Long> {

    Optional<LearnerLanguage> findByUserIdAndTargetLang(UUID userId, String targetLang);

    /** The current language first: the one selected last, else the one added first. */
    @Query("SELECT l FROM LearnerLanguage l WHERE l.userId = :userId "
            + "ORDER BY l.selectedAt DESC NULLS LAST, l.createdAt ASC, l.id ASC")
    List<LearnerLanguage> findByUserIdCurrentFirst(@Param("userId") UUID userId);

    Optional<LearnerLanguage> findByIdAndUserId(Long id, UUID userId);
}
