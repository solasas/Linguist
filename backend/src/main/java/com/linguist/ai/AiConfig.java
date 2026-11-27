package com.linguist.ai;

import org.springframework.ai.chat.client.ChatClient;
import org.springframework.ai.chat.client.advisor.SimpleLoggerAdvisor;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Primary;

/** The ChatClient for explanations and lessons (stateless; the tutor has its own, see TutorConfig). Model and temperature come from application.properties. */
@Configuration
class AiConfig {

    static final String SYSTEM_MESSAGE = """
            You are a patient language teacher. You help adult learners understand real news articles in the \
            language they are learning. Explain clearly and simply, at the learner's level, in the explanation \
            language you are given. Be accurate: never invent words, grammar rules or facts that are not in the text.""";

    @Bean
    @Primary
    ChatClient chatClient(ChatClient.Builder builder, AiBudget budget) {
        return builder
                .defaultSystem(SYSTEM_MESSAGE)
                .defaultAdvisors(new AiBudgetAdvisor(budget), new SimpleLoggerAdvisor(), new ModelCallLoggingAdvisor("main"))
                .build();
    }
}
