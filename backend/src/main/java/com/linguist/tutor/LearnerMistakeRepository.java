package com.linguist.tutor;

import java.util.List;
import java.util.UUID;

import org.springframework.data.jpa.repository.JpaRepository;

public interface LearnerMistakeRepository extends JpaRepository<LearnerMistake, Long> {
    List<LearnerMistake> findTop5ByUserIdAndLangOrderByCreatedAtDescIdDesc(UUID userId, String lang);
}
