package com.linguist.profile;

import java.util.Optional;
import java.util.UUID;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.transaction.annotation.Transactional;

public interface LearnerProfileRepository extends JpaRepository<LearnerProfile, UUID> {

    /** vector is a pgvector literal like "[0.1,0.2,...]"; null clears the embedding. */
    @Transactional
    @Modifying(clearAutomatically = true)
    @Query(value = """
            UPDATE learner_profiles
            SET interest_embedding = CAST(:vector AS vector), embedding_model = :model
            WHERE user_id = :userId
            """, nativeQuery = true)
    int updateInterestEmbedding(@Param("userId") UUID userId,
                                @Param("vector") String vector,
                                @Param("model") String model);

    /** The stored interest vector as a pgvector literal, if the interests were embedded. */
    @Query(value = """
            SELECT CAST(interest_embedding AS text) AS vector, embedding_model AS model
            FROM learner_profiles WHERE user_id = :userId AND interest_embedding IS NOT NULL
            """, nativeQuery = true)
    Optional<InterestEmbedding> findInterestEmbedding(@Param("userId") UUID userId);

    @Modifying
    @Query(value = "DELETE FROM word_taps WHERE user_id = :userId", nativeQuery = true)
    void deleteWordTaps(@Param("userId") UUID userId);

    @Modifying
    @Query(value = "DELETE FROM sentences_seen WHERE user_id = :userId", nativeQuery = true)
    void deleteSentencesSeen(@Param("userId") UUID userId);

    interface InterestEmbedding {
        String getVector();
        String getModel();
    }
}
