package com.linguist.auth;

import static org.assertj.core.api.Assertions.assertThat;

import java.time.Instant;
import java.util.List;

import org.junit.jupiter.api.Test;
import org.springframework.security.oauth2.jwt.Jwt;

class AudienceValidatorTest {

    private static Jwt jwtWithAudience(List<String> audience) {
        return Jwt.withTokenValue("t").header("alg", "ES256")
                .subject("00000000-0000-0000-0000-000000000001")
                .audience(audience)
                .issuedAt(Instant.now()).expiresAt(Instant.now().plusSeconds(60))
                .build();
    }

    @Test
    void acceptsSupabaseAuthenticatedAudience() {
        assertThat(SecurityConfig.audienceValidator("authenticated")
                .validate(jwtWithAudience(List.of("authenticated"))).hasErrors()).isFalse();
    }

    @Test
    void rejectsOtherAudiences() {
        assertThat(SecurityConfig.audienceValidator("authenticated")
                .validate(jwtWithAudience(List.of("anon"))).hasErrors()).isTrue();
    }
}
