import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../design/design.dart';
import '../onboarding_controller.dart';
import '../widgets/language_options.dart';
import '../widgets/onboarding_options_gate.dart';
import '../widgets/onboarding_scaffold.dart';

/// Screen 1: an optional first name and the language explanations are shown in.
class ExplanationLanguageStep extends ConsumerStatefulWidget {
  const ExplanationLanguageStep({super.key});

  @override
  ConsumerState<ExplanationLanguageStep> createState() => _ExplanationLanguageStepState();
}

class _ExplanationLanguageStepState extends ConsumerState<ExplanationLanguageStep> {
  late final _name = TextEditingController(text: ref.read(onboardingControllerProvider).displayName ?? '');

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final draft = ref.watch(onboardingControllerProvider);
    final controller = ref.read(onboardingControllerProvider.notifier);
    return OnboardingOptionsGate(
      builder: (context, options) => OnboardingScaffold(
        step: 1,
        title: 'What should we call you?',
        subtitle: 'Optional. Your tutor uses it too.',
        onContinue: draft.explanationChosen ? () => context.push('/onboarding/target') : null,
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          TextField(
            key: const Key('display-name'),
            controller: _name,
            maxLength: 40,
            textCapitalization: TextCapitalization.words,
            autofillHints: const [AutofillHints.givenName],
            decoration: const InputDecoration(labelText: 'First name', counterText: ''),
            onChanged: controller.setDisplayName,
          ),
          const SizedBox(height: 34),
          const Label('Explain new words in'),
          const SizedBox(height: 10),
          LanguageOptions(
            tags: options.explanationLanguages,
            selected: draft.explanationLanguage,
            onSelected: controller.setExplanationLanguage,
          ),
        ]),
      ),
    );
  }
}
