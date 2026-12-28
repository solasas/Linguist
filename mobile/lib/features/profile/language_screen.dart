import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/errors.dart';
import '../../core/labels.dart';
import '../../core/widgets/error_view.dart';
import '../../design/design.dart';
import '../onboarding/profile.dart';
import '../onboarding/profile_repository.dart';
import '../onboarding/widgets/language_options.dart';
import '../onboarding/widgets/level_options.dart';

/// Switch the language to learn, or change the level in it. Words, streak and progress in the other languages stay.
class LanguageScreen extends ConsumerStatefulWidget {
  const LanguageScreen({super.key});

  @override
  ConsumerState<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends ConsumerState<LanguageScreen> {
  String? _language; // null until the learner taps one: the current language
  String? _level; // null: the level they already have in it, if any
  bool _saving = false;
  String? _error;

  Future<void> _save(String language, String level) async {
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await ref.read(profileRepositoryProvider).switchLanguage(language, level);
      ref.invalidate(profileProvider); // Today, Words, the tutor and Progress follow it
      await ref.read(profileProvider.future);
      if (mounted) context.go('/home');
    } catch (e) {
      if (mounted) {
        setState(() => _error = friendlyMessage(e, fallback: "The language couldn't be changed. Please try again."));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(profileProvider).value;
    final options = ref.watch(onboardingOptionsProvider);
    return Scaffold(
      body: SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(Space.screen, 12, Space.screen, 0),
            child: Row(children: [
              SquareIconButton(icon: Icons.arrow_back, align: Alignment.centerLeft, tooltip: 'Back', onPressed: () => context.pop()),
            ]),
          ),
          Expanded(
            child: switch (options) {
              AsyncValue(:final value?) when profile != null => _choices(value, profile),
              AsyncError(:final error) when !options.isLoading => ErrorView(
                  error: error,
                  fallback: 'Could not load the languages.',
                  onRetry: () => ref.invalidate(onboardingOptionsProvider),
                ),
              _ => const Center(child: CircularProgressIndicator(strokeWidth: 2)),
            },
          ),
        ]),
      ),
    );
  }

  Widget _choices(OnboardingOptions options, Profile profile) {
    final language = _language ?? profile.targetLanguage;
    final level = _level ?? profile.levels[language];
    final unchanged = language == profile.targetLanguage && level == profile.cefrLevel;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Expanded(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(Space.screen, 22, Space.screen, 16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text('What do you want to read?', style: Typo.question),
            const SizedBox(height: 10),
            Text('Your words and progress in each language are kept.', style: Typo.body(15, color: Signal.textMuted)),
            const SizedBox(height: 20),
            LanguageOptions(
              tags: options.targetLanguages,
              selected: language,
              onSelected: (tag) => setState(() {
                _language = tag;
                _level = null;
              }),
            ),
            const SizedBox(height: 28),
            Label('Your level in ${languageName(language)}'),
            const SizedBox(height: 10),
            LevelOptions(levels: options.cefrLevels, selected: level, onLevel: (l) => setState(() => _level = l)),
          ]),
        ),
      ),
      if (_error != null)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Space.screen),
          child: Text(_error!, style: Typo.body(14, color: Signal.error)),
        ),
      Padding(
        padding: const EdgeInsets.fromLTRB(Space.screen, 12, Space.screen, 16),
        child: KeyedSubtree(
          key: const Key('language-save'),
          child: PrimaryButton(
            label: _saving
                ? 'Saving…'
                : level == null
                    ? 'Choose your level'
                    : 'Read ${languageName(language)}',
            onPressed: _saving || level == null || unchanged ? null : () => _save(language, level),
          ),
        ),
      ),
    ]);
  }
}
