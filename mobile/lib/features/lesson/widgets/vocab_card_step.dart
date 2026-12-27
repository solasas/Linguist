import 'package:flutter/material.dart';

import '../../../api/export.dart';
import '../../../core/widgets/romanized.dart';
import '../../../design/design.dart';

/// One word from the story with its sentence and "Save".
class VocabCardStep extends StatelessWidget {
  const VocabCardStep({super.key, required this.item, required this.saved, required this.error, required this.onSave});

  final VocabItem item;
  final bool saved;
  final String? error;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Label('New word'),
        const SizedBox(height: 12),
        Text(item.lemma, style: Typo.cardWord.fitting(item.lemma)),
        Romanized(item.lemma, style: Typo.body(18, color: Signal.textSoft)),
        const SizedBox(height: 14),
        Text('It means', style: Typo.body(14, color: Signal.textMuted)),
        Text(item.meaning, style: Typo.body(22, weight: 700)),
        const SizedBox(height: 18),
        Text('From your story', style: Typo.body(14, color: Signal.textMuted)),
        const SizedBox(height: 4),
        Text(item.sentenceFromArticle, style: Typo.articleBody),
        Romanized(item.sentenceFromArticle, style: Typo.body(15, height: 1.4, color: Signal.textMuted)),
        const SizedBox(height: 24),
        OutlinedButton(
          key: const Key('lesson-save-word'),
          onPressed: saved ? null : onSave,
          child: Text(saved ? 'Saved' : 'Save'),
        ),
        if (error != null)
          Padding(padding: const EdgeInsets.only(top: 8), child: Text(error!, style: Typo.body(14, color: Signal.error))),
      ],
    );
  }
}
