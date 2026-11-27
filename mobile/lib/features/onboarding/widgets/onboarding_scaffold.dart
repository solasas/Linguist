import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../design/design.dart';

/// Shared frame of the onboarding screens: back chevron, "STEP n / 4" with dashes,
/// a big serif title (words wrapped in *asterisks* are italic), content and the continue button.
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
    this.footer,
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

  /// Shown under the continue button (e.g. "Not sure? Start at A1").
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final canPop = context.canPop();
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, Space.screenX, 0),
              child: Row(children: [
                SizedBox(
                  width: 48,
                  height: 48,
                  child: canPop
                      ? IconButton(
                          tooltip: 'Back',
                          onPressed: () => context.pop(),
                          icon: const Icon(Icons.chevron_left, size: 30, color: Palette.ink),
                        )
                      : null,
                ),
                const Spacer(),
                Text('STEP $step / $stepCount', semanticsLabel: 'Step $step of $stepCount',
                    style: Typo.kicker.copyWith(fontSize: 12, letterSpacing: 2.5)),
                const SizedBox(width: 14),
                SizedBox(width: 82, child: _Dashes(step: step, total: stepCount)),
              ]),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(Space.screenX, 20, Space.screenX, 16),
                children: [
                  Text.rich(_titleSpan(title), style: Typo.headlineL),
                  if (subtitle != null) ...[
                    const SizedBox(height: 10),
                    Text(subtitle!, style: Typo.body.copyWith(color: Palette.inkMuted)),
                  ],
                  const SizedBox(height: 20),
                  child,
                ],
              ),
            ),
            if (error != null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Space.screenX),
                child: Text(error!, style: Typo.body.copyWith(color: Palette.vermilionText)),
              ),
            Padding(
              padding: EdgeInsets.fromLTRB(Space.screenX, 12, Space.screenX, footer == null ? 16 : 6),
              child: FilledButton(
                key: const Key('onboarding-next'),
                onPressed: onContinue,
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Text(continueLabel),
                  const SizedBox(width: 12),
                  const Icon(Icons.arrow_forward, size: 20),
                ]),
              ),
            ),
            if (footer != null) Padding(padding: const EdgeInsets.only(bottom: 8), child: Center(child: footer)),
          ],
        ),
      ),
    );
  }

  static TextSpan _titleSpan(String title) {
    final parts = title.split('*');
    return TextSpan(children: [
      for (var i = 0; i < parts.length; i++)
        if (parts[i].isNotEmpty)
          TextSpan(text: parts[i], style: i.isOdd ? const TextStyle(fontStyle: FontStyle.italic) : null),
    ]);
  }
}

class _Dashes extends StatelessWidget {
  const _Dashes({required this.step, required this.total});

  final int step;
  final int total;

  @override
  Widget build(BuildContext context) => Row(children: [
        for (var i = 0; i < total; i++) ...[
          if (i > 0) const SizedBox(width: 6),
          Expanded(child: Container(height: 3, color: i < step ? Palette.ink : Palette.rule)),
        ],
      ]);
}
