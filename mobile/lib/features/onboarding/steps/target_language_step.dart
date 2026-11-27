import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/labels.dart';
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
    return OnboardingOptionsGate(
      builder: (context, options) => OnboardingScaffold(
        step: 2,
        title: 'I want to learn',
        onContinue: draft.targetChosen ? () => context.push('/onboarding/interests') : null,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LanguageOptions(
              tags: options.targetLanguages,
              selected: draft.targetLanguage,
              onSelected: controller.setTargetLanguage,
            ),
            if (draft.targetLanguage != null) ...[
              const SizedBox(height: 16),
              Text('How well do you know ${languageName(draft.targetLanguage!)}?',
                  style: Theme.of(context).textTheme.titleMedium),
              LevelOptions(
                levels: options.cefrLevels,
                selected: draft.cefrLevel,
                notSure: draft.levelNotSure,
                onLevel: controller.setLevel,
                onNotSure: controller.setLevelNotSure,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
