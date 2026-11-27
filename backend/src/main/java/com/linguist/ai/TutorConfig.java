package com.linguist.ai;

import org.springframework.ai.chat.client.ChatClient;
import org.springframework.ai.chat.client.advisor.MessageChatMemoryAdvisor;
import org.springframework.ai.chat.client.advisor.SimpleLoggerAdvisor;
import org.springframework.ai.chat.memory.ChatMemory;
import org.springframework.ai.chat.memory.MessageWindowChatMemory;
import org.springframework.ai.chat.memory.repository.jdbc.JdbcChatMemoryRepository;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/**
 * The tutor's chat memory and ChatClient. Memory keeps the last {@link #MEMORY_MESSAGES} messages per
 * conversation in spring_ai_chat_memory (JDBC). Callers always pass the conversation id as
 * ChatMemory.CONVERSATION_ID (see TutorAi).
 */
@Configuration
class TutorConfig {

    static final int MEMORY_MESSAGES = 20;

    @Bean
    ChatMemory tutorChatMemory(JdbcChatMemoryRepository repository) {
        return MessageWindowChatMemory.builder().chatMemoryRepository(repository).maxMessages(MEMORY_MESSAGES).build();
    }

    @Bean
    ChatClient tutorChatClient(ChatClient.Builder builder, ChatMemory tutorChatMemory, AiBudget budget) {
        return builder
                .defaultAdvisors(new AiBudgetAdvisor(budget), MessageChatMemoryAdvisor.builder(tutorChatMemory).build(),
                        new SimpleLoggerAdvisor(),
                        new ModelCallLoggingAdvisor("tutor"))
                .build();
    }
}
