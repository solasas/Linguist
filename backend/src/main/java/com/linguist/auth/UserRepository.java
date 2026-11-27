package com.linguist.auth;

import java.util.UUID;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.transaction.annotation.Transactional;

public interface UserRepository extends JpaRepository<User, UUID> {

    /**
     * Creates the row for a new Supabase user, or updates the email if it changed. Safe when two first
     * requests arrive at the same time (no duplicate-key error).
     */
    @Modifying
    @Transactional
    @Query(value = """
            INSERT INTO users (id, email) VALUES (:id, :email)
            ON CONFLICT (id) DO UPDATE SET email = EXCLUDED.email WHERE users.email IS DISTINCT FROM EXCLUDED.email
            """, nativeQuery = true)
    int upsert(@Param("id") UUID id, @Param("email") String email);
}
