import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/hindi_text.dart';
import '../../../design/design.dart';
import '../../reader/tokenizer.dart';

/// The source sentence with every occurrence of [word] (whole word, any case) filled signal.
class HighlightedSentence extends ConsumerWidget {
  const HighlightedSentence({super.key, required this.sentence, required this.word, this.style});

  final String sentence;
  final String word;
  final TextStyle? style;

  static bool isHighlighted(Token token, String word) =>
      token.isWord && token.text.toLowerCase() == word.toLowerCase();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const highlight = TextStyle(backgroundColor: Signal.signal, color: Signal.ink, fontWeight: FontWeight.w700);
    return Text.rich(
      TextSpan(children: [
        for (final token in tokenize(sentence))
          TextSpan(text: ref.shown(token.text), style: isHighlighted(token, word) ? highlight : null),
      ]),
      key: const Key('card-sentence'),
      style: style,
    );
  }
}
