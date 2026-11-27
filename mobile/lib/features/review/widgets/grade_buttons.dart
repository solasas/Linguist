import 'package:flutter/material.dart';

import '../../../design/design.dart';
import '../../vocabulary/vocab_word.dart';

/// Again / Hard / Good / Easy → SM-2 grades 1 / 3 / 4 / 5, styled for the ink review screen.
class GradeButtons extends StatelessWidget {
  const GradeButtons({super.key, required this.enabled, required this.onGrade});

  final bool enabled;
  final ValueChanged<ReviewGrade> onGrade;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text('HOW WELL DID YOU KNOW IT?', textAlign: TextAlign.center,
          style: Typo.micro.copyWith(color: Palette.onInkMuted, fontSize: 11, letterSpacing: 2.4)),
      const SizedBox(height: 14),
      Row(children: [
        for (final grade in ReviewGrade.values)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: _button(grade),
            ),
          ),
      ]),
    ]);
  }

  Widget _button(ReviewGrade grade) {
    final key = Key('grade-${grade.name}');
    final onPressed = enabled ? () => onGrade(grade) : null;
    return switch (grade) {
      ReviewGrade.good => HighlighterButton(key: key, label: grade.label, height: 60, onPressed: onPressed),
      ReviewGrade.easy => FilledButton(
          key: key,
          style: FilledButton.styleFrom(
            backgroundColor: Palette.onInk,
            foregroundColor: Palette.ink,
            minimumSize: const Size(0, 60),
            padding: EdgeInsets.zero,
          ),
          onPressed: onPressed,
          child: Text(grade.label),
        ),
      ReviewGrade.again => OnInkOutlineButton(key: key, label: grade.label, height: 60, color: Palette.coralOnInk, onPressed: onPressed),
      _ => OnInkOutlineButton(key: key, label: grade.label, height: 60, onPressed: onPressed),
    };
  }
}
