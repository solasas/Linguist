import 'package:flutter/material.dart';

import '../../vocabulary/vocab_word.dart';

/// End of a session: how many words were reviewed and how each was graded.
class ReviewSummary extends StatelessWidget {
  const ReviewSummary({super.key, required this.grades, required this.onDone});

  final Map<ReviewGrade, int> grades;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final total = grades.values.fold(0, (a, b) => a + b);
    final text = Theme.of(context).textTheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.celebration, size: 48, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 12),
            Text(total == 0 ? 'Nothing to review right now.' : 'You reviewed $total ${total == 1 ? 'word' : 'words'}.',
                key: const Key('review-total'), style: text.titleLarge),
            const SizedBox(height: 16),
            if (total > 0)
              for (final grade in ReviewGrade.values)
                ListTile(
                  key: Key('summary-${grade.name}'),
                  dense: true,
                  title: Text(grade.label),
                  trailing: Text('${grades[grade] ?? 0}', style: text.titleMedium),
                ),
            const SizedBox(height: 16),
            FilledButton(key: const Key('review-done'), onPressed: onDone, child: const Text('Done')),
          ],
        ),
      ),
    );
  }
}
