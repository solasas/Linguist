import 'package:flutter/material.dart';

import '../../../design/design.dart';

enum OptionState { idle, correct, wrong, dimmed }

/// One answer pill with its letter (A–D). After checking: the right answer is highlighted with a check
/// and "CORRECT"; the learner's wrong choice turns vermilion, struck through, with "YOURS".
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
    return Semantics(
      button: onTap != null,
      label: '$letter. $label${correct ? ', correct answer' : wrong ? ', your answer, wrong' : ''}',
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: InkWell(
          borderRadius: BorderRadius.circular(Radii.chip),
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 66),
            padding: const EdgeInsets.fromLTRB(8, 8, 20, 8),
            decoration: BoxDecoration(
              gradient: correct ? Palette.highlighter : null,
              color: wrong ? Palette.vermilionTint : null,
              border: Border.all(
                color: wrong ? Palette.vermilionText : Palette.ink,
                width: correct ? 2.5 : 1.5,
              ),
              borderRadius: BorderRadius.circular(Radii.chip),
            ),
            child: Row(children: [
              Container(
                width: 50,
                height: 50,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: correct ? Palette.ink : wrong ? Palette.vermilionText : null,
                  border: correct || wrong ? null : Border.all(color: Palette.ink, width: 1.5),
                ),
                child: correct
                    ? const Icon(Icons.check, color: Palette.highlightB, size: 24)
                    : Text(letter, style: Typo.kicker.copyWith(fontSize: 14, color: wrong ? Palette.onInk : Palette.ink)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  label,
                  style: Typo.button.copyWith(
                    fontSize: 18,
                    fontWeight: correct ? FontWeight.w700 : FontWeight.w400,
                    color: state == OptionState.dimmed ? Palette.inkMuted : Palette.ink,
                    decoration: wrong ? TextDecoration.lineThrough : null,
                    decorationColor: Palette.vermilionText,
                  ),
                ),
              ),
              if (correct) Text('CORRECT', style: Typo.micro.copyWith(color: Palette.ink, fontSize: 11)),
              if (wrong) Text('YOURS', style: Typo.micro.copyWith(color: Palette.vermilionText, fontSize: 11)),
            ]),
          ),
        ),
      ),
    );
  }
}
