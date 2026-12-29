package com.linguist.profile;

import java.time.Instant;
import java.util.List;
import java.util.UUID;

import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;

/** Request and response bodies for /api/me. Language codes are BCP 47 tags; support is checked in ProfileService. */
public final class ProfileDtos {

    static final String BCP47 = "^[a-z]{2,3}(-[A-Za-z0-9]{2,8})*$";
    static final int MIN_DAILY_GOAL = 5;
    static final int MAX_DAILY_GOAL = 120;

    private ProfileDtos() {}

    /** GET /api/me. profile is null until the learner has saved one (onboarding). */
    public record MeResponse(UserView user, ProfileView profile, List<LanguageView> languages) {}

    public record UserView(UUID id, String email, Instant memberSince) {}

    /** personalized: the interests have an embedding, so the feed can be ranked by them. */
    public record ProfileView(
            String explanationLanguage,
            String interfaceLanguage,
            List<String> interests,
            int dailyGoalMinutes,
            boolean personalized,
            String displayName,
            boolean shareTaps) {}

    /** PUT /api/me/tap-sharing */
    public record TapSharingRequest(@NotNull Boolean enabled) {}

    public record LanguageView(long id, String targetLanguage, CefrLevel cefrLevel, Instant addedAt) {}

    /** PUT /api/me/profile. interfaceLanguage defaults to explanationLanguage. */
    public record ProfileRequest(
            @NotBlank @Pattern(regexp = BCP47) String explanationLanguage,
            @Pattern(regexp = BCP47) String interfaceLanguage,
            @NotNull @Size(min = 1, max = 10) List<@NotBlank @Size(max = 40) String> interests,
            @NotNull @Min(MIN_DAILY_GOAL) @Max(MAX_DAILY_GOAL) Integer dailyGoalMinutes,
            @Size(max = 40) String displayName) {}

    /** POST /api/me/languages */
    public record AddLanguageRequest(
            @NotBlank @Pattern(regexp = BCP47) String targetLanguage,
            @NotNull CefrLevel cefrLevel) {}

    /** PATCH /api/me/languages/{id} */
    public record UpdateLanguageRequest(@NotNull CefrLevel cefrLevel) {}

    /** GET /api/me/options: choices the onboarding and settings screens offer. */
    public record Options(
            List<String> explanationLanguages,
            List<String> interfaceLanguages,
            List<String> targetLanguages,
            List<CefrLevel> cefrLevels,
            List<String> interestSuggestions,
            int minDailyGoalMinutes,
            int maxDailyGoalMinutes) {}
}
