package com.linguist.config;

/** A request that passed Bean Validation but breaks a business rule. Mapped to 400. */
public class InvalidRequestException extends RuntimeException {

    public InvalidRequestException(String message) {
        super(message);
    }
}
