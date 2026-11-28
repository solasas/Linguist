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
        title: language == null ? 'What do you want to read?' : 'How much ${languageName(language)} can you read?',
        onContinue: draft.targetChosen ? () => context.push('/onboarding/interests') : null,
        footer: language == null
            ? null
            : TextButton(
                key: const Key('level-not-sure'),
                onPressed: () {
                  controller.setLevelNotSure();
                  context.push('/onboarding/interests');
                },
                child: Text.rich(TextSpan(children: [
                  TextSpan(text: 'Not sure? ', style: Typo.body(14, color: Signal.textMuted)),
                  TextSpan(text: 'Start at $notSureLevel', style: Typo.body(14, weight: 700)),
                  TextSpan(text: ' and change it any time', style: Typo.body(14, color: Signal.textMuted)),
                ])),
              ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          LanguageOptions(tags: options.targetLanguages, selected: language, onSelected: controller.setTargetLanguage),
          if (language != null) ...[
            const SizedBox(height: 30),
            const Label('Your level'),
            const SizedBox(height: 10),
            LevelOptions(
              levels: options.cefrLevels,
              selected: draft.levelNotSure ? null : draft.cefrLevel,
              onLevel: controller.setLevel,
            ),
          ],
        ]),
      ),
    );
  }
}
