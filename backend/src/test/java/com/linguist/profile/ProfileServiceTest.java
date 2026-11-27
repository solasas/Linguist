package com.linguist.profile;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.ArgumentMatchers.isNull;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import org.junit.jupiter.api.Test;
import org.mockito.ArgumentCaptor;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.test.util.ReflectionTestUtils;
import org.springframework.transaction.support.TransactionCallback;
import org.springframework.transaction.support.TransactionTemplate;

import com.linguist.ai.AiResultException;
import com.linguist.ai.EmbeddingService;
import com.linguist.auth.CurrentUser;
import com.linguist.auth.UserRepository;
import com.linguist.config.ConflictException;
import com.linguist.config.InvalidRequestException;
import com.linguist.config.LinguistProperties;
import com.linguist.config.ResourceNotFoundException;
import com.linguist.profile.ProfileDtos.AddLanguageRequest;
import com.linguist.profile.ProfileDtos.ProfileRequest;
import com.linguist.profile.ProfileDtos.UpdateLanguageRequest;

class ProfileServiceTest {

    static final CurrentUser USER = new CurrentUser(UUID.randomUUID(), "learner@example.com");

    final UserRepository users = mock(UserRepository.class);
    final LearnerProfileRepository profiles = mock(LearnerProfileRepository.class);
    final LearnerLanguageRepository languages = mock(LearnerLanguageRepository.class);
    final EmbeddingService embeddings = mock(EmbeddingService.class);
    final LinguistProperties properties = new LinguistProperties(
            new LinguistProperties.Languages(List.of("en", "te"), List.of("fr", "de")), List.of("sport"));
    final TransactionTemplate inline = new TransactionTemplate() {
        @Override
        public <T> T execute(TransactionCallback<T> action) {
            return action.doInTransaction(null);
        }
    };
    final ProfileService service = new ProfileService(users, profiles, languages, embeddings, properties, inline);

    static ProfileRequest profile(String explanation, String ui, List<String> interests) {
        return new ProfileRequest(explanation, ui, interests, 15, null);
    }

    void storedProfileAfterSave() {
        LearnerProfile stored = new LearnerProfile(USER.id());
        stored.update("en", "en", List.of("sport"), 15);
        when(profiles.findById(USER.id())).thenReturn(Optional.empty(), Optional.of(stored));
    }

    /** The database assigns ids; mocked repositories do not. */
    static LearnerLanguage withId(LearnerLanguage language, long id) {
        ReflectionTestUtils.setField(language, "id", id);
        return language;
    }

    @Test
    void normalizesInterests() {
        assertThat(ProfileService.normalizeInterests(List.of(" Sport ", "sport", "Climate  Change")))
                .containsExactly("sport", "climate change");
        assertThatThrownBy(() -> ProfileService.normalizeInterests(List.of(" ")))
                .isInstanceOf(InvalidRequestException.class);
    }

    @Test
    void rejectsUnsupportedExplanationAndInterfaceLanguages() {
        assertThatThrownBy(() -> service.saveProfile(USER, profile("de", null, List.of("sport"))))
                .isInstanceOf(InvalidRequestException.class).hasMessageContaining("explanationLanguage");
        assertThatThrownBy(() -> service.saveProfile(USER, profile("en", "ja", List.of("sport"))))
                .isInstanceOf(InvalidRequestException.class).hasMessageContaining("interfaceLanguage");
        verify(profiles, never()).save(any());
    }

    @Test
    void savesProfileWithInterfaceDefaultAndEmbedsInterests() {
        storedProfileAfterSave();
        when(embeddings.embedQuery(anyString()))
                .thenReturn(new EmbeddingService.QueryEmbedding(new float[] {0.5f, -1f}, "nvidia/test"));

        service.saveProfile(USER, profile("te", null, List.of("Sport")));

        ArgumentCaptor<LearnerProfile> saved = ArgumentCaptor.forClass(LearnerProfile.class);
        verify(profiles).save(saved.capture());
        assertThat(saved.getValue().getExplanationLang()).isEqualTo("te");
        assertThat(saved.getValue().getInterfaceLang()).isEqualTo("te");
        verify(profiles).updateInterestEmbedding(USER.id(), "[0.5,-1.0]", "nvidia/test");
    }

    @Test
    void savesProfileEvenWhenEmbeddingFails() {
        storedProfileAfterSave();
        when(embeddings.embedQuery(anyString())).thenThrow(new AiResultException("bad vector"));

        assertThat(service.saveProfile(USER, profile("en", null, List.of("sport"))).interests()).containsExactly("sport");

        verify(profiles).updateInterestEmbedding(eq(USER.id()), isNull(), isNull());
    }

    @Test
    void addsOnlySupportedNewTargetLanguages() {
        when(languages.saveAndFlush(any())).thenAnswer(inv -> withId(inv.getArgument(0), 1L));
        when(languages.findByUserIdAndTargetLang(USER.id(), "de")).thenReturn(Optional.empty());

        assertThat(service.addLanguage(USER, new AddLanguageRequest("de", CefrLevel.A2)).cefrLevel())
                .isEqualTo(CefrLevel.A2);
        assertThatThrownBy(() -> service.addLanguage(USER, new AddLanguageRequest("en", CefrLevel.A2)))
                .isInstanceOf(InvalidRequestException.class).hasMessageContaining("targetLanguage");
    }

    @Test
    void duplicateTargetLanguageIsAConflict() {
        when(languages.findByUserIdAndTargetLang(USER.id(), "fr"))
                .thenReturn(Optional.of(new LearnerLanguage(USER.id(), "fr", CefrLevel.B1)));
        assertThatThrownBy(() -> service.addLanguage(USER, new AddLanguageRequest("fr", CefrLevel.A1)))
                .isInstanceOf(ConflictException.class);

        when(languages.findByUserIdAndTargetLang(USER.id(), "de")).thenReturn(Optional.empty());
        when(languages.saveAndFlush(any())).thenThrow(new DataIntegrityViolationException("unique"));
        assertThatThrownBy(() -> service.addLanguage(USER, new AddLanguageRequest("de", CefrLevel.A1)))
                .isInstanceOf(ConflictException.class);
    }

    @Test
    void updatesOnlyTheLearnersOwnLanguage() {
        LearnerLanguage de = withId(new LearnerLanguage(USER.id(), "de", CefrLevel.A2), 7L);
        when(languages.findByIdAndUserId(7L, USER.id())).thenReturn(Optional.of(de));
        when(languages.saveAndFlush(de)).thenReturn(de);

        assertThat(service.updateLanguage(USER, 7L, new UpdateLanguageRequest(CefrLevel.C1)).cefrLevel())
                .isEqualTo(CefrLevel.C1);
        assertThatThrownBy(() -> service.updateLanguage(USER, 8L, new UpdateLanguageRequest(CefrLevel.C1)))
                .isInstanceOf(ResourceNotFoundException.class);
    }
}
