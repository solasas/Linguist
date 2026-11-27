package com.linguist.lesson;

import java.util.Optional;
import java.util.UUID;

import org.springframework.data.jpa.repository.JpaRepository;

public interface LessonRepository extends JpaRepository<LessonEntity, Long> {

    Optional<LessonEntity> findByUserIdAndContentItemId(UUID userId, Long contentItemId);

    Optional<LessonEntity> findByIdAndUserId(Long id, UUID userId);
}
