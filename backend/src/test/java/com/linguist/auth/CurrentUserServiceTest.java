package com.linguist.auth;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import java.time.Instant;
import java.util.Optional;
import java.util.UUID;

import org.junit.jupiter.api.Test;
import org.springframework.security.oauth2.jwt.Jwt;

import com.linguist.config.InvalidRequestException;

class CurrentUserServiceTest {

    static final UUID ID = UUID.randomUUID();

    final UserRepository users = mock(UserRepository.class);
    final CurrentUserService service = new CurrentUserService(users);

    static Jwt jwt(String subject, String email) {
        Jwt.Builder builder = Jwt.withTokenValue("t").header("alg", "ES256").subject(subject)
                .issuedAt(Instant.now()).expiresAt(Instant.now().plusSeconds(60));
        if (email != null) builder.claim("email", email);
        return builder.build();
    }

    @Test
    void createsTheUserOnFirstRequest() {
        when(users.findById(ID)).thenReturn(Optional.empty());

        assertThat(service.resolve(jwt(ID.toString(), "a@example.com"))).isEqualTo(new CurrentUser(ID, "a@example.com"));

        verify(users).upsert(ID, "a@example.com");
    }

    @Test
    void doesNotWriteForAKnownUserWithTheSameEmail() {
        when(users.findById(ID)).thenReturn(Optional.of(new User(ID, "a@example.com")));

        service.resolve(jwt(ID.toString(), "a@example.com"));

        verify(users, never()).upsert(any(), any());
    }

    @Test
    void updatesAChangedEmail() {
        when(users.findById(ID)).thenReturn(Optional.of(new User(ID, "old@example.com")));

        service.resolve(jwt(ID.toString(), "new@example.com"));

        verify(users).upsert(ID, "new@example.com");
    }

    @Test
    void rejectsTokensWithoutEmailOrWithANonUuidSubject() {
        assertThatThrownBy(() -> service.resolve(jwt(ID.toString(), null)))
                .isInstanceOf(InvalidRequestException.class).hasMessageContaining("email");
        assertThatThrownBy(() -> service.resolve(jwt(ID.toString(), " ")))
                .isInstanceOf(InvalidRequestException.class);
        assertThatThrownBy(() -> service.resolve(jwt("service-role", "a@example.com")))
                .isInstanceOf(InvalidRequestException.class).hasMessageContaining("subject");
        verify(users, never()).upsert(any(), any());
    }
}
