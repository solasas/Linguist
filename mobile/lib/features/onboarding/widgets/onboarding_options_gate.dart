import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/error_view.dart';
import '../onboarding_controller.dart';
import '../profile.dart';
import '../profile_repository.dart';

/// Loads the onboarding choices from the backend, then builds the step with them.
class OnboardingOptionsGate extends ConsumerStatefulWidget {
  const OnboardingOptionsGate({super.key, required this.builder});

  final Widget Function(BuildContext context, OnboardingOptions options) builder;

  @override
  ConsumerState<OnboardingOptionsGate> createState() => _OnboardingOptionsGateState();
}

class _OnboardingOptionsGateState extends ConsumerState<OnboardingOptionsGate> {
  bool _defaultsApplied = false;

  @override
  Widget build(BuildContext context) {
    final options = ref.watch(onboardingOptionsProvider);
    return options.when(
      loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => Scaffold(
        body: ErrorView(
          error: e,
          fallback: 'Could not load the options.',
          onRetry: () => ref.invalidate(onboardingOptionsProvider),
        ),
      ),
      data: (opts) {
        if (!_defaultsApplied) {
          _defaultsApplied = true;
          Future.microtask(() => ref.read(onboardingControllerProvider.notifier).applyDefaults(opts));
        }
        return widget.builder(context, opts);
      },
    );
  }
}
