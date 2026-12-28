import 'package:flutter/material.dart';

import '../../../api/export.dart';
import '../../../core/widgets/hindi_text.dart';
import '../../../design/design.dart';
import '../lesson_data.dart';
import 'option_tile.dart';

/// Multiple choice about the story: the question in the language being learned with its translation under it.
/// The answer is checked right away; the clue sheet is shown by the lesson screen.
class QuestionStepView extends StatelessWidget {
  const QuestionStepView({
    super.key,
    required this.question,
    required this.check,
    required this.checking,
    required this.error,
    required this.onAnswer,
  });

  final LessonQuestion question;
  final QuestionCheck? check;
  final bool checking;
  final String? error;
  final ValueChanged<int> onAnswer;

  OptionState _state(int i) {
    final c = check;
    if (c == null) return OptionState.idle;
    if (i == c.correctIndex) return OptionState.correct;
    if (i == c.chosenIndex) return OptionState.wrong;
    return OptionState.dimmed;
  }

  @override
  Widget build(BuildContext context) {
    final c = check;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Label('Question about your story'),
        const SizedBox(height: 12),
        HindiText(question.question, style: Typo.question),
        ScriptLine(question.question, style: Typo.body(16, height: 1.4, color: Signal.textSoft)),
        if (question.translation != null) ...[
          const SizedBox(height: 10),
          Text(question.translation!, style: Typo.body(16, color: Signal.textMuted)),
        ],
        const SizedBox(height: 22),
        const Hairline(),
        for (var i = 0; i < question.options.length; i++)
          OptionTile(
            key: Key('option-$i'),
            letter: String.fromCharCode(65 + i),
            label: question.options[i],
            state: _state(i),
            onTap: c == null && !checking ? () => onAnswer(i) : null,
          ),
        if (checking) const Padding(padding: EdgeInsets.all(16), child: LinearProgressIndicator()),
        if (error != null)
          Padding(padding: const EdgeInsets.only(top: 8), child: Text(error!, style: Typo.body(14, color: Signal.error))),
      ],
    );
  }
}

/// Paper sheet after an answer: "Right." or "Close. Here's the clue.", the explanation and the story's sentence.
class ClueSheet extends StatelessWidget {
  const ClueSheet({super.key, required this.check, required this.child});

  final QuestionCheck check;
  final Widget child; // the next button

  @override
  Widget build(BuildContext context) {
    final right = check.correct == true;
    return Container(
      decoration: const BoxDecoration(color: Signal.paper, borderRadius: Corners.sheet),
      padding: const EdgeInsets.fromLTRB(Space.screen, 22, Space.screen, 18),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
        Text(right ? 'Right.' : "Close. Here's the clue.", key: const Key('feedback'),
            style: Typo.sectionTitle.copyWith(fontSize: 26, color: Signal.textOnPaper)),
        if (check.explanation != null) ...[
          const SizedBox(height: 8),
          HindiText(check.explanation!, style: Typo.body(16, height: 1.45, color: Signal.textOnPaperSoft)),
        ],
        if (check.evidence != null) ...[
          const SizedBox(height: 8),
          HindiText('The story says “${check.evidence}”', key: const Key('evidence'),
              style: Typo.body(15, height: 1.45, color: Signal.textOnPaper).copyWith(fontStyle: FontStyle.italic)),
          ScriptLine(check.evidence!, style: Typo.body(14, height: 1.4, color: Signal.textOnPaperMuted)),
        ],
        const SizedBox(height: 16),
        child,
      ]),
    );
  }
}
