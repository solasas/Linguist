import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../onboarding_controller.dart';
import '../widgets/interest_chips.dart';
import '../widgets/onboarding_options_gate.dart';
import '../widgets/onboarding_scaffold.dart';

/// Screen 3: at least [minInterests] topics; the feed favours them.
class InterestsStep extends ConsumerWidget {
  const InterestsStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(onboardingControllerProvider);
    final controller = ref.read(onboardingControllerProvider.notifier);
    return OnboardingOptionsGate(
      builder: (context, options) => OnboardingScaffold(
        step: 3,
        title: 'What do you *like* to read about?',
        subtitle: 'Pick at least $minInterests (${draft.interests.length} selected).',
        onContinue: draft.interestsChosen ? () => context.push('/onboarding/goal') : null,
        child: InterestChips(
          suggestions: options.interestSuggestions,
          selected: draft.interests,
          onToggle: controller.toggleInterest,
        ),
      ),
    );
  }
}
