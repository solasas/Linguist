import 'package:flutter/material.dart';

import '../../vocabulary/vocab_word.dart';

/// Again / Hard / Good / Easy → SM-2 grades 1 / 3 / 4 / 5.
class GradeButtons extends StatelessWidget {
  const GradeButtons({super.key, required this.enabled, required this.onGrade});

  final bool enabled;
  final ValueChanged<ReviewGrade> onGrade;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final grade in ReviewGrade.values)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: grade == ReviewGrade.good
                  ? FilledButton(
                      key: Key('grade-${grade.name}'),
                      onPressed: enabled ? () => onGrade(grade) : null,
                      child: Text(grade.label))
                  : OutlinedButton(
                      key: Key('grade-${grade.name}'),
                      onPressed: enabled ? () => onGrade(grade) : null,
                      child: Text(grade.label)),
            ),
          ),
      ],
    );
  }
}
