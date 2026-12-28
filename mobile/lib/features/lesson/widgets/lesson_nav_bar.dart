import 'package:flutter/material.dart';

import '../../../design/design.dart';

class LessonNavBar extends StatelessWidget {
  const LessonNavBar({
    super.key,
    required this.canGoBack,
    required this.isLast,
    required this.canContinue,
    required this.submitting,
    required this.nextLabel,
    required this.onBack,
    required this.onNext,
    required this.onFinish,
    this.onPaper = false,
  });

  final bool canGoBack;
  final bool isLast;
  final bool canContinue;
  final bool submitting;
  final String nextLabel;
  final VoidCallback onBack;
  final VoidCallback onNext;
  final VoidCallback onFinish;
  final bool onPaper; // inside the answer panel

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      if (canGoBack) ...[
        SquareIconButton(key: const Key('lesson-back'), icon: Icons.arrow_back, tooltip: 'Back', size: 52, onPaper: onPaper, onPressed: onBack),
        const SizedBox(width: 10),
      ],
      Expanded(
        child: FilledButton(
          key: const Key('lesson-next'),
          onPressed: !canContinue || submitting ? null : (isLast ? onFinish : onNext),
          child: Text(isLast ? (submitting ? 'Submitting…' : 'Finish') : nextLabel),
        ),
      ),
    ]);
  }
}
