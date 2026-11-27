import 'package:flutter/material.dart';

import '../../../api/export.dart';
import '../../../design/design.dart';
import '../lesson_data.dart';
import 'option_tile.dart';
import 'step_title.dart';

/// Multiple choice: the answer is checked right away and the explanation shown.
class QuestionStepView extends StatelessWidget {
  const QuestionStepView({
    super.key,
    required this.question,
    required this.number,
    required this.total,
    required this.check,
    required this.checking,
    required this.error,
    required this.onAnswer,
  });

  final LessonQuestion question;
  final int number; // 1-based
  final int total;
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
        StepTitle(kicker: 'Question $number of $total · from your article', title: question.question),
        const SizedBox(height: 22),
        for (var i = 0; i < question.options.length; i++)
          OptionTile(
            key: Key('option-$i'),
            letter: String.fromCharCode(65 + i),
            label: question.options[i],
            state: _state(i),
            onTap: c == null && !checking ? () => onAnswer(i) : null,
          ),
        if (checking)
          const Padding(
            padding: EdgeInsets.all(16),
            child: LinearProgressIndicator(color: Palette.ink, backgroundColor: Palette.rule),
          ),
        if (error != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(error!, style: Typo.body.copyWith(color: Palette.vermilionText)),
          ),
        if (c != null) ...[
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.only(left: 18, top: 2, bottom: 2),
            decoration: const BoxDecoration(border: Border(left: BorderSide(color: Palette.ink, width: 4))),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(c.correct == true ? 'Correct!' : 'Not quite.',
                  key: const Key('feedback'), style: Typo.headlineS.copyWith(fontStyle: FontStyle.italic)),
              if (c.explanation != null) ...[
                const SizedBox(height: 4),
                Text(c.explanation!, style: Typo.body.copyWith(fontSize: 16)),
              ],
            ]),
          ),
        ],
      ],
    );
  }
}
