import 'package:flutter/material.dart';

/// Shared frame of the onboarding screens: progress, title, content and the continue button.
class OnboardingScaffold extends StatelessWidget {
  const OnboardingScaffold({
    super.key,
    required this.step,
    required this.title,
    required this.child,
    required this.onContinue,
    this.subtitle,
    this.continueLabel = 'Continue',
    this.error,
  });

  static const stepCount = 4;

  final int step; // 1-based
  final String title;
  final String? subtitle;
  final Widget child;

  /// Null disables the button.
  final VoidCallback? onContinue;
  final String continueLabel;
  final String? error;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('Step $step of $stepCount'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: LinearProgressIndicator(value: step / stepCount),
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Text(title, style: theme.textTheme.headlineSmall),
                  if (subtitle != null) ...[const SizedBox(height: 4), Text(subtitle!)],
                  const SizedBox(height: 16),
                  child,
                ],
              ),
            ),
            if (error != null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(error!, style: TextStyle(color: theme.colorScheme.error)),
              ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: FilledButton(
                key: const Key('onboarding-next'),
                onPressed: onContinue,
                child: Text(continueLabel),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
