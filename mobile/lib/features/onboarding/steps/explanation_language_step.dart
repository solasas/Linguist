import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../onboarding_controller.dart';
import '../widgets/language_options.dart';
import '../widgets/onboarding_options_gate.dart';
import '../widgets/onboarding_scaffold.dart';

/// Screen 1: the language explanations and the app are shown in.
class ExplanationLanguageStep extends ConsumerWidget {
  const ExplanationLanguageStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(onboardingControllerProvider);
    final controller = ref.read(onboardingControllerProvider.notifier);
    return OnboardingOptionsGate(
      builder: (context, options) => OnboardingScaffold(
        step: 1,
        title: 'Explain things to me in',
        subtitle: 'Translations and explanations use this language.',
        onContinue: draft.explanationChosen ? () => context.push('/onboarding/target') : null,
        child: LanguageOptions(
          tags: options.explanationLanguages,
          selected: draft.explanationLanguage,
          onSelected: controller.setExplanationLanguage,
        ),
      ),
    );
  }
}
