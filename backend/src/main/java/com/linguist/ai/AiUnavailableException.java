package com.linguist.ai;

/** The model service could not be reached or refused the call (after the client's own retries). 503 to clients. */
public class AiUnavailableException extends RuntimeException {
    public AiUnavailableException(String message, Throwable cause) {
        super(message, cause);
    }
}
