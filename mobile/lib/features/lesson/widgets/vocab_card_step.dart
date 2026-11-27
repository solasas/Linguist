import 'package:flutter/material.dart';

import '../../../api/export.dart';

/// One vocabulary card with its sentence from the article and a "Save" button.
class VocabCardStep extends StatelessWidget {
  const VocabCardStep({
    super.key,
    required this.item,
    required this.saved,
    required this.error,
    required this.onSave,
  });

  final VocabItem item;
  final bool saved;
  final String? error;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('New word', style: text.labelLarge),
            const SizedBox(height: 8),
            Text(item.lemma, style: text.headlineMedium),
            const SizedBox(height: 4),
            Text(item.meaning, style: text.titleMedium),
            const SizedBox(height: 16),
            Text(item.sentenceFromArticle, style: const TextStyle(fontStyle: FontStyle.italic)),
            const SizedBox(height: 24),
            OutlinedButton.icon(
              key: const Key('lesson-save-word'),
              onPressed: saved ? null : onSave,
              icon: Icon(saved ? Icons.check : Icons.bookmark_add_outlined),
              label: Text(saved ? 'Saved' : 'Save'),
            ),
            if (error != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
              ),
          ],
        ),
      ),
    );
  }
}
