import 'package:flutter/material.dart';

import '../../../design/design.dart';
import '../../reader/tokenizer.dart';

/// The source sentence with every occurrence of [word] (whole word, any case) marked with the highlighter.
class HighlightedSentence extends StatelessWidget {
  const HighlightedSentence({super.key, required this.sentence, required this.word, this.style, this.textAlign});

  final String sentence;
  final String word;
  final TextStyle? style;
  final TextAlign? textAlign;

  static bool isHighlighted(Token token, String word) =>
      token.isWord && token.text.toLowerCase() == word.toLowerCase();

  @override
  Widget build(BuildContext context) {
    const highlight = TextStyle(color: Palette.ink, backgroundColor: Palette.highlightA);
    return Text.rich(
      TextSpan(children: [
        for (final token in tokenize(sentence))
          TextSpan(text: token.text, style: isHighlighted(token, word) ? highlight : null),
      ]),
      key: const Key('card-sentence'),
      textAlign: textAlign,
      style: style,
    );
  }
}
