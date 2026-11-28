import 'package:flutter/material.dart';

import '../../../design/design.dart';
import '../../vocabulary/vocab_word.dart';

/// End of a session: how many words were practised and how each was graded.
class ReviewSummary extends StatelessWidget {
  const ReviewSummary({super.key, required this.grades, required this.onDone});

  final Map<ReviewGrade, int> grades;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final total = grades.values.fold(0, (a, b) => a + b);
    return ListView(
      padding: const EdgeInsets.all(Space.screen),
      children: [
        const Label('Practice done'),
        const SizedBox(height: 12),
        Text(total == 0 ? 'Nothing to practise right now.' : 'You practised $total ${total == 1 ? 'word' : 'words'}.',
            key: const Key('review-total'), style: Typo.greeting),
        const SizedBox(height: 22),
        if (total > 0)
          for (final grade in ReviewGrade.values)
            Container(
              key: Key('summary-${grade.name}'),
              padding: const EdgeInsets.symmetric(vertical: Space.rowY),
              decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Signal.rule))),
              child: Row(children: [
                Expanded(child: Text(grade.label, style: Typo.bodyText)),
                Text('${grades[grade] ?? 0}', style: Typo.statNumber),
              ]),
            ),
        const SizedBox(height: 26),
        KeyedSubtree(key: const Key('review-done'), child: PrimaryButton(label: 'Done', onPressed: onDone)),
      ],
    );
  }
}
