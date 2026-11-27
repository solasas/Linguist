package com.linguist.ai;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.when;

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.slf4j.LoggerFactory;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.ai.chat.messages.AssistantMessage;
import org.springframework.ai.chat.metadata.ChatResponseMetadata;
import org.springframework.ai.chat.metadata.DefaultUsage;
import org.springframework.ai.chat.model.ChatModel;
import org.springframework.ai.chat.model.ChatResponse;
import org.springframework.ai.chat.model.Generation;
import org.springframework.ai.chat.prompt.ChatOptions;
import org.springframework.ai.chat.prompt.Prompt;

import ch.qos.logback.classic.Logger;
import ch.qos.logback.classic.spi.ILoggingEvent;
import ch.qos.logback.core.read.ListAppender;

class ModelCallLoggingAdvisorTest {

    ListAppender<ILoggingEvent> logs;
    Logger logger;
    ChatModel chatModel;

    @BeforeEach
    void setUp() {
        logger = (Logger) LoggerFactory.getLogger(ModelCallLoggingAdvisor.class);
        logs = new ListAppender<>();
        logs.start();
        logger.addAppender(logs);
        chatModel = mock(ChatModel.class);
        when(chatModel.getOptions()).thenReturn(ChatOptions.builder().build());
    }

    @AfterEach
    void tearDown() {
        logger.detachAppender(logs);
    }

    static Map<String, Object> keyValues(ILoggingEvent event) {
        return event.getKeyValuePairs().stream().collect(Collectors.toMap(kv -> kv.key, kv -> String.valueOf(kv.value)));
    }

    @Test
    void logsModelTokenUsageAndLatency() {
        when(chatModel.call(any(Prompt.class))).thenReturn(new ChatResponse(
                List.of(new Generation(new AssistantMessage("Hallo"))),
                ChatResponseMetadata.builder().model("meta/llama-3.3-70b-instruct")
                        .usage(new DefaultUsage(120, 30)).build()));
        ChatClient client = ChatClient.builder(chatModel).defaultAdvisors(new ModelCallLoggingAdvisor("main")).build();

        assertThat(client.prompt().user("Hi").call().content()).isEqualTo("Hallo");

        ILoggingEvent event = logs.list.getFirst();
        assertThat(event.getMessage()).isEqualTo("Model call finished");
        assertThat(keyValues(event)).containsEntry("ai.client", "main")
                .containsEntry("ai.model", "meta/llama-3.3-70b-instruct")
                .containsEntry("ai.tokens.prompt", "120")
                .containsEntry("ai.tokens.completion", "30")
                .containsEntry("ai.tokens.total", "150")
                .containsKey("ai.latency_ms");
    }

    @Test
    void logsFailuresWithTheirLatency() {
        when(chatModel.call(any(Prompt.class))).thenThrow(new IllegalStateException("boom"));
        ChatClient client = ChatClient.builder(chatModel).defaultAdvisors(new ModelCallLoggingAdvisor("tutor")).build();

        assertThatThrownBy(() -> client.prompt().user("Hi").call().content()).isInstanceOf(IllegalStateException.class);
        ILoggingEvent event = logs.list.getFirst();
        assertThat(keyValues(event)).containsEntry("ai.client", "tutor").containsEntry("ai.error", "IllegalStateException")
                .containsKey("ai.latency_ms");
    }

    @Test
    void providerFailuresAreToldApartFromBadAnswers() {
        assertThat(AiFailures.isProviderFailure(new RuntimeException(new com.openai.errors.OpenAIIoException("timeout")))).isTrue();
        assertThat(AiFailures.isProviderFailure(new java.io.UncheckedIOException(new java.io.IOException("reset")))).isTrue();
        assertThat(AiFailures.isProviderFailure(new IllegalStateException("Unrecognized token 'not'"))).isFalse();
    }
}
