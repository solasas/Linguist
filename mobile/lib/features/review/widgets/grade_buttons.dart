import 'package:flutter/material.dart';

import '../../../design/design.dart';
import '../../vocabulary/vocab_word.dart';

/// Forgot / Hard / Good / Easy (SM-2 grades 1 / 3 / 4 / 5), each with when the word comes back.
class GradeButtons extends StatelessWidget {
  const GradeButtons({super.key, required this.enabled, required this.onGrade, this.nextDays = const {}});

  final bool enabled;
  final ValueChanged<ReviewGrade> onGrade;
  final Map<ReviewGrade, int> nextDays;

  static String when(int days) => days <= 0 ? 'today' : (days == 1 ? 'in 1 day' : 'in $days days');

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const Label('How well did you know it?'),
      const SizedBox(height: 12),
      Row(children: [
        for (final grade in ReviewGrade.values) ...[
          if (grade != ReviewGrade.values.first) const SizedBox(width: 6),
          Expanded(child: _button(grade)),
        ],
      ]),
    ]);
  }

  Widget _button(ReviewGrade grade) {
    final good = grade == ReviewGrade.good;
    final labelColor = switch (grade) {
      ReviewGrade.again => Signal.error,
      ReviewGrade.easy => Signal.success,
      ReviewGrade.good => Signal.ink,
      _ => Signal.text,
    };
    final days = nextDays[grade];
    return Semantics(
      button: true,
      label: [grade.label, if (days != null) when(days)].join(', '),
      excludeSemantics: true,
      child: Material(
        color: good ? Signal.signal : Colors.transparent,
        shape: good ? const RoundedRectangleBorder() : const RoundedRectangleBorder(side: BorderSide(color: Signal.ruleStrong)),
        child: InkWell(
          key: Key('grade-${grade.name}'),
          onTap: enabled ? () => onGrade(grade) : null,
          child: Container(
            height: 70,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            alignment: Alignment.centerLeft,
            child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(grade.label, style: Typo.body(17, weight: 700, color: labelColor)),
              if (days != null)
                Text(when(days), style: Typo.body(13, color: good ? Signal.textOnPaperSoft : Signal.textMuted)),
            ]),
          ),
        ),
      ),
    );
  }
}
