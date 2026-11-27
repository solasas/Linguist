import 'package:flutter/material.dart';

import '../../../api/export.dart';
import '../../../design/design.dart';

/// One vocabulary card with its sentence from the article and a "Save" button.
class VocabCardStep extends StatelessWidget {
  const VocabCardStep({
    super.key,
    required this.item,
    required this.number,
    required this.total,
    required this.saved,
    required this.error,
    required this.onSave,
  });

  final VocabItem item;
  final int number;
  final int total;
  final bool saved;
  final String? error;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Kicker('New word', color: Palette.vermilionText),
        Text('$number of $total'.toUpperCase(), style: Typo.micro),
        const SizedBox(height: 14),
        Text(item.lemma, style: Typo.screenTitle.copyWith(fontSize: 58)),
        const SizedBox(height: 8),
        Text(item.meaning, style: Typo.button.copyWith(fontSize: 22, fontWeight: FontWeight.w700, color: Palette.ink)),
        const SizedBox(height: 22),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(color: Palette.paperSunken, borderRadius: BorderRadius.circular(18)),
          child: Text(item.sentenceFromArticle, style: Typo.tutorBody.copyWith(fontStyle: FontStyle.italic, fontSize: 19)),
        ),
        const SizedBox(height: 22),
        OutlinedButton.icon(
          key: const Key('lesson-save-word'),
          onPressed: saved ? null : onSave,
          icon: Icon(saved ? Icons.check : Icons.bookmark_add_outlined),
          label: Text(saved ? 'Saved' : 'Save'),
        ),
        if (error != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(error!, style: Typo.body.copyWith(color: Palette.vermilionText)),
          ),
      ],
    );
  }
}
