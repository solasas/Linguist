package com.linguist.ai;

import org.springframework.ai.chat.client.ChatClientRequest;
import org.springframework.ai.chat.client.ChatClientResponse;
import org.springframework.ai.chat.client.advisor.api.CallAdvisor;
import org.springframework.ai.chat.client.advisor.api.CallAdvisorChain;
import org.springframework.core.Ordered;

/** Checks the learner's daily AI budget before every model call; runs first, so nothing is stored on refusal. */
public class AiBudgetAdvisor implements CallAdvisor {

    private final AiBudget budget;

    public AiBudgetAdvisor(AiBudget budget) {
        this.budget = budget;
    }

    @Override
    public ChatClientResponse adviseCall(ChatClientRequest request, CallAdvisorChain chain) {
        budget.consume();
        return chain.nextCall(request);
    }

    @Override
    public String getName() {
        return "AiBudgetAdvisor";
    }

    @Override
    public int getOrder() {
        return Ordered.HIGHEST_PRECEDENCE; // before chat memory: a refused call leaves no trace
    }
}
