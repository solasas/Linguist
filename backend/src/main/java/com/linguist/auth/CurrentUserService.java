package com.linguist.auth;

import java.util.UUID;

import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.stereotype.Service;

import com.linguist.config.InvalidRequestException;

/** Turns a validated Supabase JWT into the current learner and makes sure their users row exists. */
@Service
public class CurrentUserService {

    private final UserRepository users;

    public CurrentUserService(UserRepository users) {
        this.users = users;
    }

    /** Reads "sub" and "email"; creates the users row on the first request (and keeps the email current). */
    public CurrentUser resolve(Jwt jwt) {
        UUID id;
        try {
            id = UUID.fromString(jwt.getSubject());
        } catch (IllegalArgumentException | NullPointerException ex) {
            throw new InvalidRequestException("The access token subject is not a user id");
        }
        String email = jwt.getClaimAsString("email");
        if (email == null || email.isBlank()) {
            throw new InvalidRequestException("The access token has no email claim");
        }
        boolean known = users.findById(id).map(u -> u.getEmail().equals(email)).orElse(false);
        if (!known) {
            users.upsert(id, email);
        }
        return new CurrentUser(id, email);
    }
}
