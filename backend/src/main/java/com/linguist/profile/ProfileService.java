package com.linguist.profile;

import java.time.Instant;
import java.util.Arrays;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.transaction.support.TransactionTemplate;

import com.linguist.ai.EmbeddingService;
import com.linguist.auth.CurrentUser;
import com.linguist.auth.User;
import com.linguist.auth.UserRepository;
import com.linguist.config.ConflictException;
import com.linguist.config.InvalidRequestException;
import com.linguist.config.LinguistProperties;
import com.linguist.config.ResourceNotFoundException;
import com.linguist.profile.ProfileDtos.AddLanguageRequest;
import com.linguist.profile.ProfileDtos.LanguageView;
import com.linguist.profile.ProfileDtos.MeResponse;
import com.linguist.profile.ProfileDtos.Options;
import com.linguist.profile.ProfileDtos.ProfileRequest;
import com.linguist.profile.ProfileDtos.ProfileView;
import com.linguist.profile.ProfileDtos.UpdateLanguageRequest;
import com.linguist.profile.ProfileDtos.UserView;

/** The learner's profile and target languages. The users row already exists (CurrentUserService). */
@Service
public class ProfileService {

    private static final Logger log = LoggerFactory.getLogger(ProfileService.class);

    private final UserRepository users;
    private final LearnerProfileRepository profiles;
    private final LearnerLanguageRepository languages;
    private final EmbeddingService embeddingService;
    private final LinguistProperties properties;
    private final TransactionTemplate tx;

    public ProfileService(UserRepository users, LearnerProfileRepository profiles,
                          LearnerLanguageRepository languages, EmbeddingService embeddingService,
                          LinguistProperties properties, TransactionTemplate tx) {
        this.users = users;
        this.profiles = profiles;
        this.languages = languages;
        this.embeddingService = embeddingService;
        this.properties = properties;
        this.tx = tx;
    }

    @Transactional(readOnly = true)
    public MeResponse me(CurrentUser currentUser) {
        UUID id = currentUser.id();
        User user = users.findById(id).orElseThrow(() -> new ResourceNotFoundException("User not found"));
        ProfileView profile = profiles.findById(id).map(ProfileService::view).orElse(null);
        List<LanguageView> targets = languages.findByUserIdCurrentFirst(id).stream()
                .map(ProfileService::view).toList();
        return new MeResponse(new UserView(id, user.getEmail(), user.getCreatedAt()), profile, targets);
    }

    /**
     * Creates or updates the profile, then embeds the interests outside the transaction when they changed.
     * If embedding fails the profile is still saved, with personalized=false.
     */
    public ProfileView saveProfile(CurrentUser currentUser, ProfileRequest request) {
        List<String> supported = properties.languages().explanation();
        checkSupported(request.explanationLanguage(), supported, "explanationLanguage");
        String interfaceLanguage = request.interfaceLanguage() == null
                ? request.explanationLanguage() : request.interfaceLanguage();
        checkSupported(interfaceLanguage, supported, "interfaceLanguage");
        List<String> interests = normalizeInterests(request.interests());

        UUID userId = currentUser.id();
        boolean needsEmbedding = Boolean.TRUE.equals(tx.execute(status -> {
            LearnerProfile profile = profiles.findById(userId).orElseGet(() -> new LearnerProfile(userId));
            boolean changed = !interests.equals(profile.getInterests()) || profile.getEmbeddingModel() == null;
            profile.update(request.explanationLanguage(), interfaceLanguage, interests, request.dailyGoalMinutes());
            profile.setDisplayName(request.displayName());
            profiles.save(profile);
            return changed;
        }));
        if (needsEmbedding) {
            embedInterests(userId, interests);
        }
        return profiles.findById(userId).map(ProfileService::view).orElseThrow();
    }

    /** The learner's choice to have their taps recorded (off by default). Off deletes everything recorded so far. */
    @Transactional
    public ProfileView setTapSharing(CurrentUser currentUser, boolean enabled) {
        LearnerProfile profile = profiles.findById(currentUser.id())
                .orElseThrow(() -> new ResourceNotFoundException("Profile not found"));
        profile.shareTaps(enabled, Instant.now());
        profiles.saveAndFlush(profile); // locks the row first, so ReadingLog cannot add rows after the delete
        if (!enabled) {
            profiles.deleteWordTaps(currentUser.id());
            profiles.deleteSentencesSeen(currentUser.id());
        }
        return view(profile);
    }

    /** Adds a target language. 409 if the learner already studies it. */
    public LanguageView addLanguage(CurrentUser currentUser, AddLanguageRequest request) {
        checkSupported(request.targetLanguage(), properties.languages().target(), "targetLanguage");
        UUID userId = currentUser.id();
        if (languages.findByUserIdAndTargetLang(userId, request.targetLanguage()).isPresent()) {
            throw conflict(request.targetLanguage());
        }
        try {
            return view(languages.saveAndFlush(new LearnerLanguage(userId, request.targetLanguage(), request.cefrLevel())));
        } catch (DataIntegrityViolationException ex) { // added by a parallel request
            throw conflict(request.targetLanguage());
        }
    }

    /** Changes the level of one of the learner's languages. 404 if it is not theirs. */
    @Transactional
    public LanguageView updateLanguage(CurrentUser currentUser, long languageId, UpdateLanguageRequest request) {
        LearnerLanguage language = languages.findByIdAndUserId(languageId, currentUser.id())
                .orElseThrow(() -> new ResourceNotFoundException("Language " + languageId + " not found"));
        language.setCefrLevel(request.cefrLevel());
        return view(languages.saveAndFlush(language));
    }

    /** Makes one of the learner's languages the current one. 404 if it is not theirs. */
    @Transactional
    public LanguageView selectLanguage(CurrentUser currentUser, long languageId) {
        LearnerLanguage language = languages.findByIdAndUserId(languageId, currentUser.id())
                .orElseThrow(() -> new ResourceNotFoundException("Language " + languageId + " not found"));
        language.select(Instant.now());
        return view(languages.saveAndFlush(language));
    }

    /**
     * What the reader needs: the explanation language (default: the first supported one before onboarding)
     * and the learner's level in targetLanguage (null if they do not study it).
     */
    @Transactional(readOnly = true)
    public ReadingPreferences readingPreferences(UUID userId, String targetLanguage) {
        String explanation = profiles.findById(userId).map(LearnerProfile::getExplanationLang)
                .orElse(properties.languages().explanation().getFirst());
        CefrLevel level = languages.findByUserIdAndTargetLang(userId, targetLanguage)
                .map(LearnerLanguage::getCefrLevel).orElse(null);
        return new ReadingPreferences(explanation, level);
    }

    public record ReadingPreferences(String explanationLanguage, CefrLevel level) {}

    /** The language the learner is studying now (BCP 47), if they added one. */
    @Transactional(readOnly = true)
    public Optional<String> currentTargetLanguage(UUID userId) {
        return languages.findByUserIdCurrentFirst(userId).stream().findFirst().map(LearnerLanguage::getTargetLang);
    }

    /** The learner's daily goal, if they finished onboarding. */
    @Transactional(readOnly = true)
    public Optional<Integer> dailyGoalMinutes(UUID userId) {
        return profiles.findById(userId).map(LearnerProfile::getDailyGoalMinutes);
    }

    /** The learner's interests (empty before onboarding). */
    @Transactional(readOnly = true)
    public List<String> interests(UUID userId) {
        return profiles.findById(userId).map(p -> List.copyOf(p.getInterests())).orElse(List.of());
    }

    /** The interest vector stored when the profile was saved (empty before onboarding or if embedding failed). */
    @Transactional(readOnly = true)
    public Optional<InterestVector> interestVector(UUID userId) {
        return profiles.findInterestEmbedding(userId).map(e -> new InterestVector(e.getVector(), e.getModel()));
    }

    /** vector: pgvector literal "[...]"; model: the embedding model that produced it. */
    public record InterestVector(String vector, String model) {}

    public Options options() {
        LinguistProperties.Languages supported = properties.languages();
        return new Options(supported.explanation(), supported.explanation(), supported.target(),
                Arrays.asList(CefrLevel.values()), properties.interestSuggestions(),
                ProfileDtos.MIN_DAILY_GOAL, ProfileDtos.MAX_DAILY_GOAL);
    }

    private void embedInterests(UUID userId, List<String> interests) {
        try {
            EmbeddingService.QueryEmbedding embedding =
                    embeddingService.embedQuery("News about " + String.join(", ", interests));
            profiles.updateInterestEmbedding(userId, toVectorLiteral(embedding.vector()), embedding.model());
        } catch (RuntimeException ex) {
            log.warn("Could not embed interests for {}; feed will not be personalized yet", userId, ex);
            profiles.updateInterestEmbedding(userId, null, null);
        }
    }

    /** Trims, lower-cases and de-duplicates while keeping the learner's order. */
    static List<String> normalizeInterests(List<String> raw) {
        LinkedHashSet<String> unique = new LinkedHashSet<>();
        for (String interest : raw) {
            String cleaned = interest.trim().replaceAll("\\s+", " ").toLowerCase();
            if (!cleaned.isEmpty()) {
                unique.add(cleaned);
            }
        }
        if (unique.isEmpty()) {
            throw new InvalidRequestException("interests must contain at least one non-blank value");
        }
        return List.copyOf(unique);
    }

    private static void checkSupported(String tag, List<String> supported, String field) {
        if (!supported.contains(tag)) {
            throw new InvalidRequestException(field + " '" + tag + "' is not supported; use one of " + supported);
        }
    }

    private static ConflictException conflict(String tag) {
        return new ConflictException("You already study '" + tag + "'; change its level with PATCH instead");
    }

    private static ProfileView view(LearnerProfile p) {
        return new ProfileView(p.getExplanationLang(), p.getInterfaceLang(), List.copyOf(p.getInterests()),
                p.getDailyGoalMinutes(), p.getEmbeddingModel() != null, p.getDisplayName(),
                p.getShareTapsSince() != null);
    }

    private static LanguageView view(LearnerLanguage l) {
        return new LanguageView(l.getId(), l.getTargetLang(), l.getCefrLevel(), l.getCreatedAt());
    }

    static String toVectorLiteral(float[] vector) {
        StringBuilder sb = new StringBuilder(vector.length * 10).append('[');
        for (int i = 0; i < vector.length; i++) {
            if (i > 0) sb.append(',');
            sb.append(vector[i]);
        }
        return sb.append(']').toString();
    }
}
