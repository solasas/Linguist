import 'package:flutter/material.dart';

import '../../../api/export.dart';
import '../../../core/widgets/hindi_text.dart';
import '../../../design/design.dart';

class GrammarStepView extends StatelessWidget {
  const GrammarStepView({super.key, required this.note});

  final GrammarNote note;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const Label('A pattern from your story'),
      const SizedBox(height: 12),
      HindiText(note.pattern, style: Typo.question),
      const SizedBox(height: 14),
      HindiText(note.explanation, style: Typo.bodyText),
      const SizedBox(height: 18),
      Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
        decoration: const BoxDecoration(color: Signal.inkRaised, border: Border(left: BorderSide(color: Signal.signal, width: 3))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          HindiText(note.exampleFromSentence, style: Typo.articleBody),
          ScriptLine(note.exampleFromSentence, style: Typo.body(15, height: 1.4, color: Signal.textMuted)),
        ]),
      ),
    ]);
  }
}
