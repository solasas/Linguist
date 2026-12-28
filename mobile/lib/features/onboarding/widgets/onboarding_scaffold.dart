import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../design/design.dart';

/// Shared frame of the onboarding screens: back, "STEP n OF 4" with segments, title, content and continue.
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
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(Space.screen, 12, Space.screen, 0),
              child: Row(children: [
                if (context.canPop()) ...[
                  SquareIconButton(icon: Icons.arrow_back, align: Alignment.centerLeft, tooltip: 'Back', onPressed: () => context.pop()),
                  const SizedBox(width: 16),
                ],
                Expanded(child: SegmentBar(total: stepCount, done: step)),
                const SizedBox(width: 14),
                Text('$step of $stepCount', semanticsLabel: 'Step $step of $stepCount', style: Typo.label),
              ]),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(Space.screen, 28, Space.screen, 16),
                children: [
                  Text(title, style: Typo.question),
                  if (subtitle != null) ...[
                    const SizedBox(height: 10),
                    Text(subtitle!, style: Typo.body(15, color: Signal.textMuted)),
                  ],
                  const SizedBox(height: 24),
                  child,
                ],
              ),
            ),
            if (error != null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Space.screen),
                child: Text(error!, style: Typo.body(14, color: Signal.error)),
              ),
            Padding(
              padding: EdgeInsets.fromLTRB(Space.screen, 12, Space.screen, footer == null ? 16 : 4),
              child: KeyedSubtree(
                key: const Key('onboarding-next'),
                child: PrimaryButton(label: continueLabel, onPressed: onContinue),
              ),
            ),
            if (footer != null) Padding(padding: const EdgeInsets.only(bottom: 8), child: Center(child: footer)),
          ],
        ),
      ),
    );
  }
}

/// A selectable row between hairlines: a 24px round mark (checked = signal), a lead text and an optional note.
class ChoiceRow extends StatelessWidget {
  const ChoiceRow({super.key, required this.lead, required this.selected, required this.onTap, this.note,
      this.semanticsLabel});

  final String lead;
  final String? note;
  final bool selected;
  final VoidCallback onTap;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: semanticsLabel ?? [lead, ?note].join('. '),
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 64),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Signal.rule))),
          child: Row(children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? Signal.signal : null,
                border: selected ? null : Border.all(color: Signal.ruleStrong),
              ),
              child: selected ? const Icon(Icons.check, size: 16, color: Signal.ink) : null,
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(lead, style: Typo.rowHeadline.copyWith(color: Signal.text)),
                if (note != null) ...[
                  const SizedBox(height: 2),
                  Text(note!, style: Typo.body(14, color: Signal.textMuted)),
                ],
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}
