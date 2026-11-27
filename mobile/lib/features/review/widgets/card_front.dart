import 'package:flutter/material.dart';

import '../../vocabulary/vocab_word.dart';
import 'highlighted_sentence.dart';

/// The word in the article's language and its source sentence.
class CardFront extends StatelessWidget {
  const CardFront({super.key, required this.word});

  final VocabWord word;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final sentence = word.sentence;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(word.headword, key: const Key('card-word'), style: text.headlineMedium, textAlign: TextAlign.center),
        const SizedBox(height: 16),
        if (sentence != null) HighlightedSentence(sentence: sentence, word: word.surfaceForm, style: text.bodyLarge),
        const SizedBox(height: 24),
        Text('Tap to show the meaning', style: text.bodySmall),
      ],
    );
  }
}
