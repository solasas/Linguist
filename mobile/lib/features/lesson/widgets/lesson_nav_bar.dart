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
  });

  final bool canGoBack;
  final bool isLast;
  final bool canContinue;
  final bool submitting;
  final String nextLabel;
  final VoidCallback onBack;
  final VoidCallback onNext;
  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      if (canGoBack) ...[
        SquareIconButton(key: const Key('lesson-back'), icon: Icons.arrow_back, tooltip: 'Back', size: 58, onPressed: onBack),
        const SizedBox(width: 10),
      ],
      Expanded(
        child: FilledButton(
          key: const Key('lesson-next'),
          onPressed: !canContinue || submitting ? null : (isLast ? onFinish : onNext),
          child: Row(children: [
            Expanded(child: Text(isLast ? (submitting ? 'Submitting…' : 'Finish') : nextLabel)),
            const Icon(Icons.arrow_forward, size: 22),
          ]),
        ),
      ),
    ]);
  }
}
