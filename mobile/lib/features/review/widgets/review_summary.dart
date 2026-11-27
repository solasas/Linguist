import 'package:flutter/material.dart';

import '../../../design/design.dart';
import '../../vocabulary/vocab_word.dart';

/// End of a session: how many words were reviewed and how each was graded.
class ReviewSummary extends StatelessWidget {
  const ReviewSummary({super.key, required this.grades, required this.onDone});

  final Map<ReviewGrade, int> grades;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final total = grades.values.fold(0, (a, b) => a + b);
    return ListView(
      padding: const EdgeInsets.fromLTRB(Space.screenX, 24, Space.screenX, 32),
      children: [
        const Kicker('Review complete', color: Palette.onInkMuted),
        const SizedBox(height: 12),
        Text(total == 0 ? 'Nothing to review right now.' : 'You reviewed $total ${total == 1 ? 'word' : 'words'}.',
            key: const Key('review-total'), style: Typo.headlineL.copyWith(color: Palette.onInk)),
        const SizedBox(height: 22),
        if (total > 0)
          for (final grade in ReviewGrade.values)
            Container(
              key: Key('summary-${grade.name}'),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Palette.inkRaised))),
              child: Row(children: [
                Expanded(child: Text(grade.label, style: Typo.body.copyWith(color: Palette.onInk, fontSize: 17))),
                Text('${grades[grade] ?? 0}', style: Typo.headlineS.copyWith(color: Palette.onInk)),
              ]),
            ),
        const SizedBox(height: 28),
        HighlighterButton(key: const Key('review-done'), label: 'Done', height: 56, onPressed: onDone),
      ],
    );
  }
}
