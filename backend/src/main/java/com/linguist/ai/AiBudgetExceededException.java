package com.linguist.ai;

import java.time.Instant;

/** The learner used up today's model calls (ai.AiBudget). 429 to clients. */
public class AiBudgetExceededException extends RuntimeException {

    private final int limit;
    private final Instant resetsAt;

    public AiBudgetExceededException(int limit, Instant resetsAt) {
        super("Daily AI budget of " + limit + " calls used up; resets at " + resetsAt);
        this.limit = limit;
        this.resetsAt = resetsAt;
    }

    public int limit() { return limit; }
    public Instant resetsAt() { return resetsAt; }
}
