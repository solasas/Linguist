import 'package:flutter/material.dart';

import '../../../core/widgets/hindi_text.dart';
import '../../../design/design.dart';

enum OptionState { idle, correct, wrong, dimmed }

/// One answer row (64 high) with a 32px letter box. Right answer: box filled success, text success,
/// "Right answer". The learner's wrong pick: box outlined error, text struck through, "You picked".
class OptionTile extends StatelessWidget {
  const OptionTile({super.key, required this.letter, required this.label, required this.state, required this.onTap});

  final String letter;
  final String label;
  final OptionState state;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final correct = state == OptionState.correct;
    final wrong = state == OptionState.wrong;
    final color = correct ? Signal.success : wrong ? Signal.error : Signal.text;
    return Semantics(
      button: onTap != null,
      label: '$letter. $label${correct ? '. Right answer' : wrong ? '. You picked' : ''}',
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          constraints: const BoxConstraints(minHeight: 64),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Signal.rule))),
          child: Row(children: [
            Container(
              width: 32,
              height: 32,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: Corners.small,
                color: correct ? Signal.success : null,
                border: correct ? null : Border.all(color: wrong ? Signal.error : Signal.ruleStrong),
              ),
              child: Text(letter, style: Typo.body(14, weight: 700, color: correct ? Signal.ink : (wrong ? Signal.error : Signal.textMuted))),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                HindiText(label,
                  style: Typo.body(17, weight: correct ? 600 : 500, color: state == OptionState.dimmed ? Signal.textMuted : color)
                      .copyWith(decoration: wrong ? TextDecoration.lineThrough : null, decorationColor: Signal.error)),
                ScriptLine(label, padding: EdgeInsets.zero, style: Typo.body(14, color: Signal.textMuted)),
              ]),
            ),
            if (correct) Text('Right answer', style: Typo.body(13, weight: 600, color: Signal.success)),
            if (wrong) Text('You picked', style: Typo.body(13, weight: 600, color: Signal.error)),
          ]),
        ),
      ),
    );
  }
}
