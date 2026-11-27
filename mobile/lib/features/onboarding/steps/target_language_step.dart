import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/labels.dart';
import '../../../design/design.dart';
import '../onboarding_controller.dart';
import '../widgets/language_options.dart';
import '../widgets/level_options.dart';
import '../widgets/onboarding_options_gate.dart';
import '../widgets/onboarding_scaffold.dart';

/// Screen 2: the language to learn and the learner's level in it.
class TargetLanguageStep extends ConsumerWidget {
  const TargetLanguageStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(onboardingControllerProvider);
    final controller = ref.read(onboardingControllerProvider.notifier);
    final language = draft.targetLanguage;
    return OnboardingOptionsGate(
      builder: (context, options) => OnboardingScaffold(
        step: 2,
        title: language == null ? 'Which language do you *want* to read?' : 'How much *${languageName(language)}* can you read today?',
        onContinue: draft.targetChosen ? () => context.push('/onboarding/interests') : null,
        footer: language == null
            ? null
            : TextButton(
                key: const Key('level-not-sure'),
                onPressed: () {
                  controller.setLevelNotSure();
                  context.push('/onboarding/interests');
                },
                child: Text.rich(TextSpan(
                  style: Typo.body.copyWith(color: Palette.inkBody, decoration: TextDecoration.underline),
                  children: [
                    const TextSpan(text: 'Not sure? '),
                    TextSpan(text: 'Start at $notSureLevel', style: const TextStyle(color: Palette.ink, fontWeight: FontWeight.w700)),
                    const TextSpan(text: ', change it any time'),
                  ],
                )),
              ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LanguageOptions(
              tags: options.targetLanguages,
              selected: language,
              onSelected: controller.setTargetLanguage,
            ),
            if (language != null) ...[
              const SizedBox(height: 18),
              LevelOptions(
                levels: options.cefrLevels,
                selected: draft.levelNotSure ? null : draft.cefrLevel,
                onLevel: controller.setLevel,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
