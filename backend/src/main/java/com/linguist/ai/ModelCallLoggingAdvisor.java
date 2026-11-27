package com.linguist.ai;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.ai.chat.client.ChatClientRequest;
import org.springframework.ai.chat.client.ChatClientResponse;
import org.springframework.ai.chat.client.advisor.api.CallAdvisor;
import org.springframework.ai.chat.client.advisor.api.CallAdvisorChain;
import org.springframework.ai.chat.metadata.ChatResponseMetadata;
import org.springframework.ai.chat.metadata.Usage;
import org.springframework.ai.chat.model.ChatResponse;
import org.springframework.core.Ordered;

/**
 * Logs one structured line per model call: model, token usage (from ChatResponse metadata) and latency.
 * Runs closest to the model, so memory and other advisors are not counted in the latency. Failures are logged
 * with their latency too, then rethrown.
 */
public class ModelCallLoggingAdvisor implements CallAdvisor {

    private static final Logger log = LoggerFactory.getLogger(ModelCallLoggingAdvisor.class);

    private final String client;

    /** client: which ChatClient this is ("main" or "tutor"), for the log line. */
    public ModelCallLoggingAdvisor(String client) {
        this.client = client;
    }

    @Override
    public ChatClientResponse adviseCall(ChatClientRequest request, CallAdvisorChain chain) {
        long start = System.nanoTime();
        try {
            ChatClientResponse response = chain.nextCall(request);
            long millis = (System.nanoTime() - start) / 1_000_000;
            ChatResponse chat = response.chatResponse();
            ChatResponseMetadata meta = chat == null ? null : chat.getMetadata();
            Usage usage = meta == null ? null : meta.getUsage();
            log.atInfo()
                    .addKeyValue("ai.client", client)
                    .addKeyValue("ai.model", meta == null ? null : meta.getModel())
                    .addKeyValue("ai.tokens.prompt", usage == null ? null : usage.getPromptTokens())
                    .addKeyValue("ai.tokens.completion", usage == null ? null : usage.getCompletionTokens())
                    .addKeyValue("ai.tokens.total", usage == null ? null : usage.getTotalTokens())
                    .addKeyValue("ai.latency_ms", millis)
                    .log("Model call finished");
            return response;
        } catch (RuntimeException ex) {
            log.atWarn()
                    .addKeyValue("ai.client", client)
                    .addKeyValue("ai.latency_ms", (System.nanoTime() - start) / 1_000_000)
                    .addKeyValue("ai.error", ex.getClass().getSimpleName())
                    .log("Model call failed: {}", ex.getMessage());
            throw ex;
        }
    }

    @Override
    public String getName() {
        return "ModelCallLoggingAdvisor";
    }

    /** Last before the model. */
    @Override
    public int getOrder() {
        return Ordered.LOWEST_PRECEDENCE - 1;
    }
}
