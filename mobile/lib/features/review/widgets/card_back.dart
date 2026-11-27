import 'package:flutter/material.dart';

import '../../../design/design.dart';
import '../../vocabulary/vocab_word.dart';

/// Below a dashed rule: the meaning the reader showed when the word was saved, other meanings, the example.
class CardBack extends StatelessWidget {
  const CardBack({super.key, required this.word});

  final VocabWord word;

  @override
  Widget build(BuildContext context) {
    final meaning = word.meaning;
    final meaningStyle = Typo.headlineM.copyWith(fontStyle: FontStyle.italic, fontSize: 32);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 18),
        const _DashedRule(),
        const SizedBox(height: 16),
        if (meaning == null && word.meaningText != null)
          Text(word.meaningText!, key: const Key('card-meaning'), style: meaningStyle)
        else if (meaning == null)
          Text('No meaning was saved with this word.', style: Typo.body)
        else ...[
          Text(meaning.meaningInContext, key: const Key('card-meaning'), style: meaningStyle),
          if (meaning.otherMeanings.isNotEmpty)
            Text('Also: ${meaning.otherMeanings.join(', ')}', style: Typo.body.copyWith(color: Palette.inkMuted)),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: Palette.paperSunken, borderRadius: BorderRadius.circular(20)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(meaning.example.sentence, style: Typo.tutorBody.copyWith(fontSize: 19)),
              const SizedBox(height: 6),
              Text(meaning.example.translation, style: Typo.body.copyWith(color: Palette.inkMuted)),
            ]),
          ),
        ],
      ],
    );
  }
}

class _DashedRule extends StatelessWidget {
  const _DashedRule();

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, c) {
          final n = (c.maxWidth / 14).floor();
          return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            for (var i = 0; i < n; i++) Container(width: 8, height: 1.5, color: Palette.ink),
          ]);
        },
      );
}
