import 'package:flutter/material.dart';

import '../../../design/design.dart';

/// A mono label with text under it, used in the ink explanation sheets.
class LabeledText extends StatelessWidget {
  const LabeledText({super.key, required this.label, required this.text, this.italic = false});

  final String label;
  final String text;
  final bool italic;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label.toUpperCase(), style: Typo.micro.copyWith(color: Palette.onInkMuted, fontSize: 11)),
          if (text.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(text,
                style: italic
                    ? Typo.tutorBody.copyWith(color: Palette.onInk, fontSize: 18, fontStyle: FontStyle.italic)
                    : Typo.body.copyWith(color: Palette.onInk, fontSize: 16)),
          ],
        ],
      ),
    );
  }
}

/// An example sentence with a lime rule on its left and the translation under it.
class ExampleBlock extends StatelessWidget {
  const ExampleBlock({super.key, required this.sentence, required this.translation, this.onInk = true});

  final String sentence;
  final String translation;
  final bool onInk;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 16, top: 2, bottom: 2),
      decoration: BoxDecoration(
        border: Border(left: BorderSide(color: onInk ? Palette.highlightB : Palette.ink, width: 3)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(sentence, style: Typo.tutorBody.copyWith(fontSize: 19, color: onInk ? Palette.onInk : Palette.ink)),
        const SizedBox(height: 6),
        Text(translation, style: Typo.body.copyWith(color: onInk ? Palette.onInkMuted : Palette.inkMuted)),
      ]),
    );
  }
}
