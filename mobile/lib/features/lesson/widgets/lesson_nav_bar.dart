import 'package:flutter/material.dart';

class LessonNavBar extends StatelessWidget {
  const LessonNavBar({
    super.key,
    required this.canGoBack,
    required this.isLast,
    required this.canContinue,
    required this.submitting,
    required this.onBack,
    required this.onNext,
    required this.onFinish,
  });

  final bool canGoBack;
  final bool isLast;
  final bool canContinue;
  final bool submitting;
  final VoidCallback onBack;
  final VoidCallback onNext;
  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (canGoBack) TextButton(key: const Key('lesson-back'), onPressed: onBack, child: const Text('Back')),
        const Spacer(),
        FilledButton(
          key: const Key('lesson-next'),
          onPressed: !canContinue || submitting ? null : (isLast ? onFinish : onNext),
          child: Text(isLast ? (submitting ? 'Submitting…' : 'Finish') : 'Next'),
        ),
      ],
    );
  }
}
