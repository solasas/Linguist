package com.linguist.ai;

/** An AI provider returned a result that failed validation even after one retry. */
public class AiResultException extends RuntimeException {

    public AiResultException(String message) {
        super(message);
    }
}
