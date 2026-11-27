package com.linguist.config;

/** The request clashes with existing data (e.g. a language the learner already has). Mapped to 409. */
public class ConflictException extends RuntimeException {

    public ConflictException(String message) {
        super(message);
    }
}
