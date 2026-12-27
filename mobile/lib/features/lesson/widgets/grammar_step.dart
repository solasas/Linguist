import 'package:flutter/material.dart';

import '../../../api/export.dart';
import '../../../core/widgets/romanized.dart';
import '../../../design/design.dart';

class GrammarStepView extends StatelessWidget {
  const GrammarStepView({super.key, required this.note});

  final GrammarNote note;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const Label('A pattern from your story'),
      const SizedBox(height: 12),
      Text(note.pattern, style: Typo.question.fitting(note.pattern)),
      const SizedBox(height: 14),
      Text(note.explanation, style: Typo.bodyText),
      const SizedBox(height: 18),
      Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
        decoration: const BoxDecoration(color: Signal.inkRaised, border: Border(left: BorderSide(color: Signal.signal, width: 3))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(note.exampleFromSentence, style: Typo.articleBody),
          Romanized(note.exampleFromSentence, style: Typo.body(15, height: 1.4, color: Signal.textMuted)),
        ]),
      ),
    ]);
  }
}
