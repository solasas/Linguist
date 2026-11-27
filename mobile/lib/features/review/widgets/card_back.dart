import 'package:flutter/material.dart';

import '../../vocabulary/vocab_word.dart';

/// The meaning the reader showed when the word was saved, and its example.
class CardBack extends StatelessWidget {
  const CardBack({super.key, required this.word});

  final VocabWord word;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final meaning = word.meaning;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(word.headword, style: text.titleLarge, textAlign: TextAlign.center),
        Text([meaning?.partOfSpeech ?? word.partOfSpeech, ?meaning?.gender].join(' · '), style: text.bodySmall),
        const SizedBox(height: 16),
        if (meaning == null && word.meaningText != null)
          Text(word.meaningText!, key: const Key('card-meaning'), style: text.titleMedium, textAlign: TextAlign.center)
        else if (meaning == null)
          const Text('No meaning was saved with this word.', textAlign: TextAlign.center)
        else ...[
          Text(meaning.meaningInContext, key: const Key('card-meaning'), style: text.titleMedium,
              textAlign: TextAlign.center),
          if (meaning.otherMeanings.isNotEmpty)
            Text('Also: ${meaning.otherMeanings.join(', ')}', textAlign: TextAlign.center),
          const SizedBox(height: 16),
          Text(meaning.example.sentence, style: const TextStyle(fontStyle: FontStyle.italic),
              textAlign: TextAlign.center),
          Text(meaning.example.translation, textAlign: TextAlign.center),
        ],
      ],
    );
  }
}
