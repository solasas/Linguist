import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../api/export.dart';
import '../../../core/widgets/hindi_text.dart';
import '../../../design/design.dart';
import '../lesson_data.dart';

/// Score, what was missed, and where to go next.
class LessonResultView extends StatelessWidget {
  const LessonResultView({super.key, required this.lesson, required this.result});

  final LessonData lesson;
  final AttemptResult result;

  @override
  Widget build(BuildContext context) {
    final missedQuestions = (result.questions ?? const <QuestionResult>[]).where((q) => q.correct != true).toList();
    final missedBlanks = (result.fillInBlank ?? const <FillBlankResult>[]).where((b) => b.correct != true).toList();
    final percent = ((result.score ?? 0) * 100).round();
    return ListView(
      padding: const EdgeInsets.fromLTRB(Space.screen, 8, Space.screen, 24),
      children: [
        const Label('Lesson done'),
        const SizedBox(height: 8),
        Text('$percent%', key: const Key('lesson-score'), style: Typo.streakNumber),
        Text('${result.correct ?? 0} of ${result.total ?? 0} correct', style: Typo.sectionTitle),
        const SizedBox(height: 16),
        if (missedQuestions.isEmpty && missedBlanks.isEmpty)
          Text('Nothing missed — great work!', style: Typo.bodyText)
        else
          const Label('What you missed'),
        for (final q in missedQuestions) _missedQuestion(q),
        for (final b in missedBlanks) _missedBlank(b),
        const SizedBox(height: 24),
        KeyedSubtree(
          key: const Key('review-words'),
          child: PrimaryButton(label: 'Practise your words', onPressed: () => context.push('/review')),
        ),
        const SizedBox(height: 8),
        OutlinedButton(key: const Key('back-to-feed'), onPressed: () => context.go('/home'),
            child: const Text('Back to Today')),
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
      title: HindiText(q.question, style: Typo.bodyText),
      subtitle: HindiText(['Your answer: ${option(r.chosenIndex)}', 'Correct: ${option(r.correctIndex)}',
          ?r.explanation].join('\n'), style: Typo.body(14, height: 1.5, color: Signal.textMuted)),
    );
  }

  Widget _missedBlank(FillBlankResult r) {
    final b = lesson.blanks.where((b) => b.index == r.index).firstOrNull;
    if (b == null) return const SizedBox.shrink();
    final given = (r.given ?? '').isEmpty ? '—' : r.given!;
    return ListTile(
      key: Key('missed-blank-${r.index}'),
      contentPadding: EdgeInsets.zero,
      title: HindiText(b.sentenceWithBlank, style: Typo.bodyText),
      subtitle: HindiText('Your answer: $given\nCorrect: ${r.answer ?? ''}',
          style: Typo.body(14, height: 1.5, color: Signal.textMuted)),
    );
  }
}
