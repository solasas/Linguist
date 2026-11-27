import 'package:flutter/material.dart';

import '../../../api/export.dart';

class GrammarStepView extends StatelessWidget {
  const GrammarStepView({super.key, required this.note});

  final GrammarNote note;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Grammar', style: text.labelLarge),
            const SizedBox(height: 8),
            Text(note.pattern, style: text.headlineSmall),
            const SizedBox(height: 12),
            Text(note.explanation),
            const SizedBox(height: 16),
            Text(note.exampleFromSentence, style: const TextStyle(fontStyle: FontStyle.italic)),
          ],
        ),
      ),
    );
  }
}
