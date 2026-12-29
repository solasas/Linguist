import '../../api/export.dart';

/// What the app needs to know about the learner: the backend's profile plus the language they study now (listed first).
/// Built from the generated [MeResponse] of GET /api/me (see ApiProfileRepository).
class Profile {
  const Profile({
    required this.explanationLanguage,
    required this.targetLanguage,
    required this.cefrLevel,
    required this.interests,
    required this.dailyGoalMinutes,
    this.personalized = false,
    this.displayName,
    this.memberSince,
    this.otherLevels = const {},
    this.shareTaps = false,
  });

  final String explanationLanguage; // BCP 47, e.g. "en"
  final String targetLanguage; // BCP 47, e.g. "de"
  final String cefrLevel;
  final List<String> interests;
  final int dailyGoalMinutes;
  final bool personalized;
  final String? displayName; // "Priya" (optional)
  final DateTime? memberSince; // numbers the daily edition
  final Map<String, String> otherLevels; // languages the learner also studies → CEFR level

  /// The learner agreed that the words they look up are recorded for predictions.
  final bool shareTaps;

  /// CEFR level per language studied, the current one included.
  Map<String, String> get levels => {...otherLevels, targetLanguage: cefrLevel};

  /// Null while onboarding is unfinished: no profile saved yet, or no target language added yet.
  static Profile? fromMe(MeResponse me) {
    final profile = me.profile;
    final language = me.languages?.firstOrNull;
    final explanation = profile?.explanationLanguage;
    final target = language?.targetLanguage;
    final level = language?.cefrLevel?.json;
    if (profile == null || explanation == null || target == null || level == null) return null;
    return Profile(
      explanationLanguage: explanation,
      targetLanguage: target,
      cefrLevel: level,
      interests: profile.interests ?? const [],
      dailyGoalMinutes: profile.dailyGoalMinutes ?? 15,
      personalized: profile.personalized ?? false,
      displayName: profile.displayName,
      memberSince: me.user?.memberSince,
      shareTaps: profile.shareTaps ?? false,
      otherLevels: {
        for (final l in me.languages!.skip(1))
          if (l.targetLanguage != null && l.cefrLevel?.json != null) l.targetLanguage!: l.cefrLevel!.json!,
      },
    );
  }

  /// Body for PUT /api/me/profile.
  ProfileRequest toRequest() => ProfileRequest(
        displayName: displayName,
        explanationLanguage: explanationLanguage,
        interests: interests,
        dailyGoalMinutes: dailyGoalMinutes,
      );
}

/// Choices offered during onboarding (GET /api/me/options).
class OnboardingOptions {
  const OnboardingOptions({
    required this.explanationLanguages,
    required this.targetLanguages,
    required this.cefrLevels,
    required this.interestSuggestions,
  });

  final List<String> explanationLanguages;
  final List<String> targetLanguages;
  final List<String> cefrLevels;
  final List<String> interestSuggestions;

  factory OnboardingOptions.fromApi(Options options) => OnboardingOptions(
        explanationLanguages: options.explanationLanguages ?? const [],
        targetLanguages: options.targetLanguages ?? const [],
        cefrLevels: [
          for (final level in options.cefrLevels ?? const <OptionsCefrLevels>[])
            if (level.json != null) level.json!,
        ],
        interestSuggestions: options.interestSuggestions ?? const [],
      );
}
