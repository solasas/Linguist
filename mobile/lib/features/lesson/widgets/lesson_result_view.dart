import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../api/export.dart';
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
      padding: const EdgeInsets.fromLTRB(Space.screenX, 8, Space.screenX, 32),
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 26),
          decoration: BoxDecoration(color: Palette.ink, borderRadius: BorderRadius.circular(Radii.cardLarge)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Kicker('Lesson complete', color: Palette.onInkMuted),
            const SizedBox(height: 12),
            GradientText('$percent%', key: const Key('lesson-score'), style: Typo.heroNumeral.copyWith(fontSize: 120)),
            const SizedBox(height: 8),
            Text('${result.correct ?? 0} of ${result.total ?? 0} correct',
                style: Typo.headlineS.copyWith(color: Palette.onInk)),
          ]),
        ),
        const SizedBox(height: 26),
        if (missedQuestions.isEmpty && missedBlanks.isEmpty)
          Text('Nothing missed — great work!', style: Typo.headlineS.copyWith(fontStyle: FontStyle.italic))
        else
          const SectionLabel('What you missed', ruleWidth: 1.5),
        for (final q in missedQuestions) _missedQuestion(q),
        for (final b in missedBlanks) _missedBlank(b),
        const SizedBox(height: 28),
        FilledButton(
          key: const Key('review-words'),
          onPressed: () => context.push('/review'),
          child: const Text('Review words'),
        ),
        const SizedBox(height: 10),
        OutlinedButton(key: const Key('back-to-feed'), onPressed: () => context.go('/home'),
            child: const Text('Back to your edition')),
      ],
    );
  }

  Widget _missed(Key key, String title, List<String> lines) => Container(
        key: key,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Palette.rule))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(title, style: Typo.headlineS.copyWith(fontSize: 24)),
          const SizedBox(height: 6),
          Text(lines.join('\n'), style: Typo.body),
        ]),
      );

  Widget _missedQuestion(QuestionResult r) {
    final q = lesson.questions.where((q) => q.index == r.index).firstOrNull;
    if (q == null) return const SizedBox.shrink();
    String option(int? i) => i != null && i >= 0 && i < q.options.length ? q.options[i] : '—';
    return _missed(Key('missed-question-${r.index}'), q.question,
        ['Your answer: ${option(r.chosenIndex)}', 'Correct: ${option(r.correctIndex)}', ?r.explanation]);
  }

  Widget _missedBlank(FillBlankResult r) {
    final b = lesson.blanks.where((b) => b.index == r.index).firstOrNull;
    if (b == null) return const SizedBox.shrink();
    final given = (r.given ?? '').isEmpty ? '—' : r.given!;
    return _missed(Key('missed-blank-${r.index}'), b.sentenceWithBlank, ['Your answer: $given', 'Correct: ${r.answer ?? ''}']);
  }
}
