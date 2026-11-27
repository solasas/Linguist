package com.linguist.ai;

import java.io.IOException;
import java.util.concurrent.TimeoutException;

import com.openai.errors.OpenAIIoException;
import com.openai.errors.OpenAIRetryableException;
import com.openai.errors.OpenAIServiceException;

/**
 * Tells a failed model call (network, timeout, HTTP error from the provider) apart from an answer that could not be
 * read. Only the latter is worth asking again: the OpenAI client already retried the former.
 */
public final class AiFailures {

    private AiFailures() {}

    public static boolean isProviderFailure(Throwable error) {
        for (Throwable t = error; t != null; t = t.getCause() == t ? null : t.getCause()) {
            if (t instanceof OpenAIServiceException || t instanceof OpenAIIoException
                    || t instanceof OpenAIRetryableException || t instanceof IOException
                    || t instanceof TimeoutException || t instanceof AiUnavailableException) {
                return true;
            }
        }
        return false;
    }

    /** Rethrows a provider failure as AiUnavailableException (and a used-up budget as is); else returns. */
    static void rethrowIfProviderFailure(RuntimeException ex, String what) {
        if (ex instanceof AiUnavailableException unavailable) {
            throw unavailable;
        }
        if (ex instanceof AiBudgetExceededException budget) { // not worth asking again either
            throw budget;
        }
        if (isProviderFailure(ex)) {
            throw new AiUnavailableException(what + " failed: " + ex.getMessage(), ex);
        }
    }
}
