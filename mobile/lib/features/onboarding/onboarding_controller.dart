import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'profile.dart';
import 'profile_repository.dart';

const minInterests = 3;
const maxInterests = 10;
const dailyGoalChoices = [5, 10, 15, 20];

/// "Not sure" in the level step starts the learner at this level.
const notSureLevel = 'A1';

/// Answers collected across the four onboarding screens.
class OnboardingDraft {
  const OnboardingDraft({
    this.explanationLanguage,
    this.targetLanguage,
    this.cefrLevel,
    this.levelNotSure = false,
    this.interests = const [],
    this.dailyGoalMinutes = 15,
    this.displayName,
  });

  final String? explanationLanguage;
  final String? targetLanguage;
  final String? cefrLevel;
  final bool levelNotSure;
  final List<String> interests;
  final int dailyGoalMinutes;
  final String? displayName; // optional first name

  bool get explanationChosen => explanationLanguage != null;
  bool get targetChosen => targetLanguage != null && cefrLevel != null;
  bool get interestsChosen => interests.length >= minInterests;
  bool get isComplete => explanationChosen && targetChosen && interestsChosen;

  OnboardingDraft copyWith({
    String? explanationLanguage,
    String? targetLanguage,
    String? cefrLevel,
    bool? levelNotSure,
    List<String>? interests,
    int? dailyGoalMinutes,
    String? displayName,
  }) =>
      OnboardingDraft(
        explanationLanguage: explanationLanguage ?? this.explanationLanguage,
        targetLanguage: targetLanguage ?? this.targetLanguage,
        cefrLevel: cefrLevel ?? this.cefrLevel,
        levelNotSure: levelNotSure ?? this.levelNotSure,
        interests: interests ?? this.interests,
        dailyGoalMinutes: dailyGoalMinutes ?? this.dailyGoalMinutes,
        displayName: displayName ?? this.displayName,
      );

  Profile toProfile() => Profile(
        explanationLanguage: explanationLanguage!,
        targetLanguage: targetLanguage!,
        cefrLevel: cefrLevel!,
        interests: interests,
        dailyGoalMinutes: dailyGoalMinutes,
        displayName: displayName,
      );
}

class OnboardingController extends Notifier<OnboardingDraft> {
  @override
  OnboardingDraft build() => const OnboardingDraft();

  /// Pre-selects a language when the backend offers only one choice.
  void applyDefaults(OnboardingOptions options) {
    state = state.copyWith(
      explanationLanguage: state.explanationLanguage ??
          (options.explanationLanguages.length == 1 ? options.explanationLanguages.first : null),
      targetLanguage: state.targetLanguage ??
          (options.targetLanguages.length == 1 ? options.targetLanguages.first : null),
    );
  }

  void setExplanationLanguage(String tag) => state = state.copyWith(explanationLanguage: tag);
  void setTargetLanguage(String tag) => state = state.copyWith(targetLanguage: tag);
  void setLevel(String level) => state = state.copyWith(cefrLevel: level, levelNotSure: false);
  void setLevelNotSure() => state = state.copyWith(cefrLevel: notSureLevel, levelNotSure: true);
  void setDailyGoal(int minutes) => state = state.copyWith(dailyGoalMinutes: minutes);
  void setDisplayName(String name) => state = state.copyWith(displayName: name.trim());

  void toggleInterest(String interest) {
    final current = [...state.interests];
    if (current.contains(interest)) {
      current.remove(interest);
    } else if (current.length < maxInterests) {
      current.add(interest);
    }
    state = state.copyWith(interests: current);
  }

  /// Saves the profile and refreshes [profileProvider]; the router then leaves onboarding.
  Future<Profile> submit() async {
    final saved = await ref.read(profileRepositoryProvider).save(state.toProfile());
    ref.invalidate(profileProvider);
    return saved;
  }
}

final onboardingControllerProvider =
    NotifierProvider<OnboardingController, OnboardingDraft>(OnboardingController.new);
