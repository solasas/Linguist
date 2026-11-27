import 'package:flutter/material.dart';

import '../../../api/export.dart';
import '../../../design/design.dart';

/// The grammar note as an ink card with the article's example.
class GrammarStepView extends StatelessWidget {
  const GrammarStepView({super.key, required this.note});

  final GrammarNote note;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const Kicker('Grammar · from your article', color: Palette.vermilionText),
      const SizedBox(height: 12),
      Text(note.pattern, style: Typo.headlineL.copyWith(fontSize: 40)),
      const SizedBox(height: 16),
      Text(note.explanation, style: Typo.body.copyWith(fontSize: 17)),
      const SizedBox(height: 20),
      Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(color: Palette.ink, borderRadius: BorderRadius.circular(Radii.card)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const Kicker('In the article', color: Palette.onInkMuted),
          const SizedBox(height: 8),
          Text(note.exampleFromSentence,
              style: Typo.tutorBody.copyWith(color: Palette.onInk, fontStyle: FontStyle.italic)),
        ]),
      ),
    ]);
  }
}
