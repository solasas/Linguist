import 'package:flutter/material.dart';

import '../../../design/design.dart';
import '../progress_data.dart';

/// "By the numbers": saved / mastered / due, then lessons and average score, divided by hairlines.
class StatTiles extends StatelessWidget {
  const StatTiles({super.key, required this.progress});

  final Progress progress;

  @override
  Widget build(BuildContext context) {
    final p = progress;
    final score = p.averageLessonScore;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const SectionLabel('By the numbers', ruleWidth: 1.5),
      IntrinsicHeight(
        child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          _Stat(key: const Key('tile-saved'), value: '${p.wordsSaved}', label: 'words saved'),
          const _Divider(),
          _Stat(key: const Key('tile-mastered'), value: '${p.wordsMastered}', label: 'mastered'),
          const _Divider(),
          _Stat(key: const Key('tile-due'), value: '${p.wordsDue}', label: 'due now'),
        ]),
      ),
      Container(height: 1, color: Palette.rule),
      IntrinsicHeight(
        child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          _Stat(key: const Key('tile-lessons'), value: '${p.lessonsCompleted}', label: 'lessons, last 7 days'),
          const _Divider(),
          _Stat(
            key: const Key('tile-score'),
            value: score == null ? '—' : '${(score * 100).round()}%',
            label: 'avg. score, 7 days',
          ),
        ]),
      ),
    ]);
  }
}

class _Stat extends StatelessWidget {
  const _Stat({super.key, required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(0, 14, 12, 14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(value, style: Typo.headlineL.copyWith(fontSize: 56, height: 1)),
          const SizedBox(height: 2),
          Text(label, style: Typo.body.copyWith(fontSize: 16, color: Palette.inkMuted)),
        ]),
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) =>
      Container(width: 1, margin: const EdgeInsets.only(top: 14, bottom: 14, right: 18), color: Palette.rule);
}
