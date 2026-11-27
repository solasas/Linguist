package com.linguist.lesson;

import java.util.List;
import java.util.UUID;

import org.springframework.data.jpa.repository.JpaRepository;

public interface LessonAttemptRepository extends JpaRepository<LessonAttempt, Long> {

    List<LessonAttempt> findByLessonIdAndUserIdOrderByCompletedAtAsc(Long lessonId, UUID userId);
}
