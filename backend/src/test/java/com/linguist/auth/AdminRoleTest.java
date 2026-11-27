package com.linguist.auth;

import static org.assertj.core.api.Assertions.assertThat;

import java.time.Instant;
import java.util.List;
import java.util.Map;

import org.junit.jupiter.api.Test;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.oauth2.jwt.Jwt;

class AdminRoleTest {

    static Jwt jwt(Map<String, Object> claims) {
        Jwt.Builder b = Jwt.withTokenValue("t").header("alg", "ES256").subject("00000000-0000-0000-0000-000000000001")
                .claim("role", "authenticated").issuedAt(Instant.now()).expiresAt(Instant.now().plusSeconds(60));
        claims.forEach(b::claim);
        return b.build();
    }

    static List<String> roles(Jwt jwt) {
        return SecurityConfig.authorities(jwt).stream().map(GrantedAuthority::getAuthority).toList();
    }

    @Test
    void adminComesFromSupabaseAppMetadataOnly() {
        assertThat(roles(jwt(Map.of("app_metadata", Map.of("provider", "email", "role", "admin"))))).containsExactly("ROLE_ADMIN");
        assertThat(roles(jwt(Map.of("app_metadata", Map.of("roles", List.of("editor", "admin")))))).containsExactly("ROLE_ADMIN");
        assertThat(roles(jwt(Map.of("app_metadata", Map.of("provider", "email"))))).isEmpty();
        assertThat(roles(jwt(Map.of("user_metadata", Map.of("role", "admin"))))).isEmpty(); // users can edit this
        assertThat(roles(jwt(Map.of()))).isEmpty();
    }
}
