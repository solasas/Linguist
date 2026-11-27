import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors.dart';
import '../onboarding_controller.dart';
import '../widgets/goal_options.dart';
import '../widgets/onboarding_scaffold.dart';

/// Screen 4: minutes per day; saving the profile ends onboarding (the router then shows home).
class DailyGoalStep extends ConsumerStatefulWidget {
  const DailyGoalStep({super.key});

  @override
  ConsumerState<DailyGoalStep> createState() => _DailyGoalStepState();
}

class _DailyGoalStepState extends ConsumerState<DailyGoalStep> {
  bool _saving = false;
  String? _error;

  Future<void> _save() async {
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await ref.read(onboardingControllerProvider.notifier).submit();
    } catch (e) {
      if (mounted) {
        setState(() => _error = friendlyMessage(e, fallback: "Your profile couldn't be saved. Please try again."));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final draft = ref.watch(onboardingControllerProvider);
    return OnboardingScaffold(
      step: 4,
      title: 'How much *time* per day?',
      subtitle: 'Your edition is sized to fit. You can change it later.',
      continueLabel: _saving ? 'Saving…' : 'Start learning',
      error: _error,
      onContinue: draft.isComplete && !_saving ? _save : null,
      child: GoalOptions(
        choices: dailyGoalChoices,
        selected: draft.dailyGoalMinutes,
        onSelected: ref.read(onboardingControllerProvider.notifier).setDailyGoal,
      ),
    );
  }
}
