package com.linguist.config;

/** 422: the request is well-formed but cannot be carried out (e.g. the word is not a vocabulary item). */
public class UnprocessableException extends RuntimeException {
    public UnprocessableException(String message) {
        super(message);
    }
}
