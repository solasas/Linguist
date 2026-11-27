package com.linguist.content;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

public interface ContentSentenceRepository extends JpaRepository<ContentSentence, Long> {
    List<ContentSentence> findByContentItemIdOrderByPositionAsc(Long contentItemId);
}
