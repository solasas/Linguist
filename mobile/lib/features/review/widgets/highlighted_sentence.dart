import 'package:flutter/material.dart';

import '../../reader/tokenizer.dart';

/// The source sentence with every occurrence of [word] (whole word, any case) highlighted.
class HighlightedSentence extends StatelessWidget {
  const HighlightedSentence({super.key, required this.sentence, required this.word, this.style});

  final String sentence;
  final String word;
  final TextStyle? style;

  static bool isHighlighted(Token token, String word) =>
      token.isWord && token.text.toLowerCase() == word.toLowerCase();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final highlight = TextStyle(
      fontWeight: FontWeight.bold,
      color: colors.onPrimaryContainer,
      backgroundColor: colors.primaryContainer,
    );
    return Text.rich(
      TextSpan(children: [
        for (final token in tokenize(sentence))
          TextSpan(text: token.text, style: isHighlighted(token, word) ? highlight : null),
      ]),
      key: const Key('card-sentence'),
      textAlign: TextAlign.center,
      style: style,
    );
  }
}
