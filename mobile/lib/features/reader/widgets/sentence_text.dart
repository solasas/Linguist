import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../tokenizer.dart';

/// One sentence: every word is tappable; a long press selects the whole sentence.
class SentenceText extends StatefulWidget {
  const SentenceText({
    super.key,
    required this.text,
    required this.highlighted,
    required this.onWordTap,
    required this.onLongPress,
  });

  final String text;
  final bool highlighted;
  final ValueChanged<String> onWordTap;
  final VoidCallback onLongPress;

  @override
  State<SentenceText> createState() => _SentenceTextState();
}

class _SentenceTextState extends State<SentenceText> {
  late List<Token> _tokens;
  final _recognizers = <TapGestureRecognizer>[];

  @override
  void initState() {
    super.initState();
    _build();
  }

  @override
  void didUpdateWidget(SentenceText old) {
    super.didUpdateWidget(old);
    if (old.text != widget.text) _build();
  }

  void _build() {
    _disposeRecognizers();
    _tokens = tokenize(widget.text);
    for (final token in _tokens) {
      if (token.isWord) {
        _recognizers.add(TapGestureRecognizer()..onTap = () => widget.onWordTap(token.text));
      }
    }
  }

  void _disposeRecognizers() {
    for (final r in _recognizers) {
      r.dispose();
    }
    _recognizers.clear();
  }

  @override
  void dispose() {
    _disposeRecognizers();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    var word = 0;
    return GestureDetector(
      onLongPress: widget.onLongPress,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        decoration: BoxDecoration(
          color: widget.highlighted ? colors.primaryContainer : null,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text.rich(
          TextSpan(children: [
            for (final token in _tokens)
              TextSpan(text: token.text, recognizer: token.isWord ? _recognizers[word++] : null),
          ]),
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.5),
        ),
      ),
    );
  }
}
