package com.linguist.ai;

import org.springframework.ai.chat.client.ChatClient;
import org.springframework.ai.chat.client.advisor.SimpleLoggerAdvisor;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/** The one ChatClient for all LLM calls. Model and temperature come from application.properties. */
@Configuration
class AiConfig {

    static final String SYSTEM_MESSAGE = """
            You are a patient language teacher. You help adult learners understand real news articles in the \
            language they are learning. Explain clearly and simply, at the learner's level, in the explanation \
            language you are given. Be accurate: never invent words, grammar rules or facts that are not in the text.""";

    @Bean
    ChatClient chatClient(ChatClient.Builder builder) {
        return builder
                .defaultSystem(SYSTEM_MESSAGE)
                .defaultAdvisors(new SimpleLoggerAdvisor())
                .build();
    }
}
