import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../api/export.dart';
import '../lesson_data.dart';

/// Score, what was missed, and where to go next.
class LessonResultView extends StatelessWidget {
  const LessonResultView({super.key, required this.lesson, required this.result});

  final LessonData lesson;
  final AttemptResult result;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final missedQuestions = (result.questions ?? const <QuestionResult>[]).where((q) => q.correct != true).toList();
    final missedBlanks = (result.fillInBlank ?? const <FillBlankResult>[]).where((b) => b.correct != true).toList();
    final percent = ((result.score ?? 0) * 100).round();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('$percent%', key: const Key('lesson-score'), style: text.displayMedium, textAlign: TextAlign.center),
        Text('${result.correct ?? 0} of ${result.total ?? 0} correct', textAlign: TextAlign.center),
        const SizedBox(height: 16),
        if (missedQuestions.isEmpty && missedBlanks.isEmpty)
          const Text('Nothing missed — great work!', textAlign: TextAlign.center)
        else
          Text('What you missed', style: text.titleMedium),
        for (final q in missedQuestions) _missedQuestion(q),
        for (final b in missedBlanks) _missedBlank(b),
        const SizedBox(height: 24),
        FilledButton.icon(
          key: const Key('review-words'),
          onPressed: () => context.push('/review'),
          icon: const Icon(Icons.style),
          label: const Text('Review words'),
        ),
        const SizedBox(height: 8),
        OutlinedButton(key: const Key('back-to-feed'), onPressed: () => context.go('/home'),
            child: const Text('Back to feed')),
      ],
    );
  }

  Widget _missedQuestion(QuestionResult r) {
    final q = lesson.questions.where((q) => q.index == r.index).firstOrNull;
    if (q == null) return const SizedBox.shrink();
    String option(int? i) => i != null && i >= 0 && i < q.options.length ? q.options[i] : '—';
    return ListTile(
      key: Key('missed-question-${r.index}'),
      contentPadding: EdgeInsets.zero,
      title: Text(q.question),
      subtitle: Text(['Your answer: ${option(r.chosenIndex)}', 'Correct: ${option(r.correctIndex)}',
          ?r.explanation].join('\n')),
    );
  }

  Widget _missedBlank(FillBlankResult r) {
    final b = lesson.blanks.where((b) => b.index == r.index).firstOrNull;
    if (b == null) return const SizedBox.shrink();
    final given = (r.given ?? '').isEmpty ? '—' : r.given!;
    return ListTile(
      key: Key('missed-blank-${r.index}'),
      contentPadding: EdgeInsets.zero,
      title: Text(b.sentenceWithBlank),
      subtitle: Text('Your answer: $given\nCorrect: ${r.answer ?? ''}'),
    );
  }
}
