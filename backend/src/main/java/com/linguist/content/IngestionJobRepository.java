package com.linguist.content;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

public interface IngestionJobRepository extends JpaRepository<IngestionJob, Long> {
    Optional<IngestionJob> findTopByOrderByStartedAtDesc();
}
