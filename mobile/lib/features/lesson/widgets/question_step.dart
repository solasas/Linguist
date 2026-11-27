import 'package:flutter/material.dart';

import '../../../api/export.dart';
import '../lesson_data.dart';
import 'option_tile.dart';

/// Multiple choice: the answer is checked right away and the explanation shown.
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
    final text = Theme.of(context).textTheme;
    final c = check;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(question.question, style: text.titleLarge),
        const SizedBox(height: 16),
        for (var i = 0; i < question.options.length; i++)
          OptionTile(
            key: Key('option-$i'),
            label: question.options[i],
            state: _state(i),
            onTap: c == null && !checking ? () => onAnswer(i) : null,
          ),
        if (checking) const Padding(padding: EdgeInsets.all(16), child: LinearProgressIndicator()),
        if (error != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
          ),
        if (c != null) ...[
          const SizedBox(height: 12),
          Text(c.correct == true ? 'Correct!' : 'Not quite.', key: const Key('feedback'), style: text.titleMedium),
          if (c.explanation != null) Text(c.explanation!),
        ],
      ],
    );
  }
}
