package com.linguist.ai;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.when;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Deque;
import java.util.List;

import jakarta.validation.Validation;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.ai.chat.client.advisor.MessageChatMemoryAdvisor;
import org.springframework.ai.chat.memory.ChatMemory;
import org.springframework.ai.chat.memory.InMemoryChatMemoryRepository;
import org.springframework.ai.chat.memory.MessageWindowChatMemory;
import org.springframework.ai.chat.messages.Message;
import org.springframework.ai.chat.messages.MessageType;
import org.springframework.ai.chat.messages.AssistantMessage;
import org.springframework.ai.chat.model.ChatModel;
import org.springframework.ai.chat.model.ChatResponse;
import org.springframework.ai.chat.model.Generation;
import org.springframework.ai.chat.prompt.ChatOptions;
import org.springframework.ai.chat.prompt.Prompt;
import org.springframework.core.io.ClassPathResource;

import com.linguist.ai.TutorDtos.MistakeCategory;

/** Real ChatClients and MessageChatMemoryAdvisor over a scripted ChatModel and in-memory chat memory. */
class TutorAiTest {

    static final String GOOD = """
            {"translation":"In English.","reply":"Schön! Welchen Film hast du gesehen?","followUp":"Gehst du oft ins Kino?",
             "corrections":[{"original":"habe gegangen","corrected":"bin gegangen",
                             "explanation":"gehen uses sein in the perfect tense.","category":"CONJUGATION"}]}""";

    ChatModel chatModel;
    ChatMemory memory;
    TutorAi tutor;
    Deque<String> answers;
    List<Prompt> prompts;

    @BeforeEach
    void setUp() {
        chatModel = mock(ChatModel.class);
        when(chatModel.getOptions()).thenReturn(ChatOptions.builder().build());
        answers = new ArrayDeque<>();
        prompts = new ArrayList<>();
        when(chatModel.call(any(Prompt.class))).thenAnswer(inv -> {
            prompts.add(inv.getArgument(0));
            return new ChatResponse(List.of(new Generation(new AssistantMessage(answers.removeFirst()))));
        });
        memory = MessageWindowChatMemory.builder().chatMemoryRepository(new InMemoryChatMemoryRepository())
                .maxMessages(TutorConfig.MEMORY_MESSAGES).build();
        ChatClient tutorClient = ChatClient.builder(chatModel)
                .defaultAdvisors(MessageChatMemoryAdvisor.builder(memory).build()).build();
        ChatClient plain = ChatClient.builder(chatModel).build();
        tutor = new TutorAi(tutorClient, plain, memory, Validation.buildDefaultValidatorFactory().getValidator(),
                CacheStubs.passThrough(),
                "test-model", new ClassPathResource("prompts/tutor.st"), new ClassPathResource("prompts/tutor_opening.st"),
                new ClassPathResource("prompts/tutor_focus_opening.st"), new ClassPathResource("prompts/tutor_help.st"),
                new ClassPathResource("prompts/tutor_simpler.st"));
    }

    TutorAi.TurnInput turn(String conversationId, String text) {
        return new TutorAi.TurnInput(conversationId, "de", "en", "A2", "cinema", null,
                List.of("der Film → den Film (GENDER)"), text);
    }

    static String systemText(Prompt prompt) {
        return prompt.getInstructions().stream().filter(m -> m.getMessageType() == MessageType.SYSTEM)
                .map(Message::getText).findFirst().orElse("");
    }

    @Test
    void replyUsesTheConversationsMemoryAndKeepsItClean() {
        answers.add(GOOD);
        TutorAi.Result result = tutor.reply(turn("c-1", "Ich habe gegangen ins Kino."));

        assertThat(result.model()).isEqualTo("test-model");
        assertThat(result.turn().corrections()).singleElement()
                .satisfies(c -> assertThat(c.category()).isEqualTo(MistakeCategory.CONJUGATION));
        String system = systemText(prompts.getFirst());
        assertThat(system).contains("German", "A2", "cinema", "- der Film → den Film (GENDER)", "English",
                "Practice focus: none");

        List<Message> stored = memory.get("c-1");
        assertThat(stored).extracting(Message::getMessageType).containsExactly(MessageType.USER, MessageType.ASSISTANT);
        assertThat(stored.getFirst().getText()).isEqualTo("Ich habe gegangen ins Kino."); // no template text
        assertThat(memory.get("c-2")).isEmpty();
    }

    @Test
    void laterTurnsSeeEarlierMessagesOfTheSameConversationOnly() {
        answers.add(GOOD);
        answers.add(GOOD);
        answers.add(GOOD);
        tutor.reply(turn("c-1", "Hallo."));
        tutor.reply(turn("c-2", "Guten Tag."));
        tutor.reply(turn("c-1", "Ich mag Filme."));

        List<String> third = prompts.get(2).getInstructions().stream()
                .filter(m -> m.getMessageType() == MessageType.USER).map(Message::getText).toList();
        // earlier turn from memory (clean), then the current message (+ Spring AI's JSON format instructions)
        assertThat(third).hasSize(2);
        assertThat(third.get(0)).isEqualTo("Hallo.");
        assertThat(third.get(1)).startsWith("Ich mag Filme.");
    }

    @Test
    void anInvalidAnswerIsRetriedOnceWithoutStoringTheMessageTwice() {
        answers.add("{\"translation\":\"In English.\",\"reply\":\"\",\"corrections\":[]}");
        answers.add(GOOD);
        tutor.reply(turn("c-1", "Ich habe gegangen ins Kino."));

        assertThat(prompts).hasSize(2);
        assertThat(memory.get("c-1")).extracting(Message::getMessageType)
                .containsExactly(MessageType.USER, MessageType.ASSISTANT);
    }

    @Test
    void twoInvalidAnswersFailAndLeaveMemoryAsItWas() {
        answers.add(GOOD);
        tutor.reply(turn("c-1", "Hallo."));
        answers.add("not json");
        answers.add("{\"translation\":\"In English.\",\"reply\":\"ok\",\"corrections\":[{\"original\":\"x\"}]}");

        assertThatThrownBy(() -> tutor.reply(turn("c-1", "Noch was."))).isInstanceOf(AiResultException.class);
        assertThat(memory.get("c-1")).hasSize(2);
    }

    @Test
    void correctionsThatDoNotQuoteTheLearnerAreDropped() {
        answers.add("""
                {"translation":"In English.","reply":"Gut.","followUp":null,"corrections":[
                  {"original":"Kino","corrected":"Kino","explanation":"same","category":"OTHER"},
                  {"original":"ich gehe","corrected":"ich ging","explanation":"invented","category":"GRAMMAR"},
                  {"original":"HABE GEGANGEN","corrected":"bin gegangen","explanation":"sein","category":"CONJUGATION"}]}""");
        var result = tutor.reply(turn("c-1", "Ich habe gegangen ins Kino."));
        assertThat(result.turn().corrections()).extracting(c -> c.corrected()).containsExactly("bin gegangen");
    }

    @Test
    void memoryKeepsTheLastTwentyMessages() {
        for (int i = 0; i < 12; i++) {
            answers.add(GOOD);
            tutor.reply(turn("c-1", "Satz " + i + "."));
        }
        List<Message> stored = memory.get("c-1");
        assertThat(stored).hasSize(20);
        assertThat(stored.getFirst().getText()).isEqualTo("Satz 2.");
    }

    @Test
    void theOpeningIsStoredAsTheTutorsFirstTurn() {
        answers.add("""
                {"translation":"In English.","reply":"Hallo! Heute sprechen wir über die Bahn.","followUp":"Fährst du oft Zug?","corrections":[]}""");
        TutorAi.Result opening = tutor.opening(new TutorAi.OpeningInput("c-9", "de", "en", "B1",
                "Bahn wird teurer", "Rail fares go up in January."));

        assertThat(opening.turn().followUp()).isEqualTo("Fährst du oft Zug?");
        assertThat(systemText(prompts.getFirst())).contains("Bahn wird teurer", "Rail fares go up in January.", "B1");
        assertThat(memory.get("c-9")).singleElement().satisfies(m -> {
            assertThat(m.getMessageType()).isEqualTo(MessageType.ASSISTANT);
            assertThat(m.getText()).isEqualTo("Hallo! Heute sprechen wir über die Bahn.\nFährst du oft Zug?");
        });
    }

    @Test
    void aFocusChatOpensWithPracticeAndKeepsTheFocusInEveryTurn() {
        answers.add("""
                {"translation":"In English.","reply":"Heute üben wir Verben. (We'll practise conjugation.)","followUp":"Was hast du gestern gemacht?","corrections":[]}""");
        TutorAi.Result opening = tutor.focusOpening(new TutorAi.FocusInput("c-5", "de", "en", "A2",
                MistakeCategory.CONJUGATION, List.of("habe gegangen → bin gegangen (CONJUGATION)")));
        assertThat(opening.turn().followUp()).isEqualTo("Was hast du gestern gemacht?");
        assertThat(systemText(prompts.getFirst())).contains("conjugation (CONJUGATION)", "- habe gegangen → bin gegangen");
        assertThat(memory.get("c-5")).singleElement().extracting(Message::getMessageType).isEqualTo(MessageType.ASSISTANT);

        answers.add(GOOD);
        tutor.reply(new TutorAi.TurnInput("c-5", "de", "en", "A2", "travel", MistakeCategory.CONJUGATION, List.of(),
                "Ich habe gegangen ins Kino."));
        assertThat(systemText(prompts.getLast())).contains("Practice focus: conjugation (CONJUGATION)");
        assertThat(memory.get("c-5")).hasSize(3);
    }
}
