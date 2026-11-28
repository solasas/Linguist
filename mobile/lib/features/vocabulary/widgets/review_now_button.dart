import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../design/design.dart';

/// "Practise N words" (signal) when words are due; otherwise a quiet note.
class ReviewNowButton extends StatelessWidget {
  const ReviewNowButton({super.key, required this.dueCount});

  final int dueCount;

  @override
  Widget build(BuildContext context) {
    if (dueCount == 0) {
      return Container(
        key: const Key('nothing-due'),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: const BoxDecoration(border: Border(top: BorderSide(color: Signal.rule), bottom: BorderSide(color: Signal.rule))),
        child: Text('Nothing to practise right now. Well done.', style: Typo.body(15, color: Signal.textMuted)),
      );
    }
    return KeyedSubtree(
      key: const Key('review-now'),
      child: PrimaryButton(
        label: 'Practise $dueCount ${dueCount == 1 ? 'word' : 'words'}',
        onPressed: () => context.push('/review'),
      ),
    );
  }
}
