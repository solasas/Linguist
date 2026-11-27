import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../../design/design.dart';
import '../tokenizer.dart';

/// One sentence: every word is tappable; a long press selects the whole sentence. Saved words are
/// highlighted, the tapped word is underlined in vermilion, and the first sentence opens with a raised initial.
class SentenceText extends StatefulWidget {
  const SentenceText({
    super.key,
    required this.text,
    required this.highlighted,
    required this.onWordTap,
    required this.onLongPress,
    this.savedWords = const {},
    this.tappedWord,
    this.dropCap = false,
  });

  final String text;
  final bool highlighted;
  final ValueChanged<String> onWordTap;
  final VoidCallback onLongPress;
  final Set<String> savedWords; // lower case
  final String? tappedWord;
  final bool dropCap;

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

  TextStyle? _wordStyle(String word) {
    if (word == widget.tappedWord) {
      return const TextStyle(
        decoration: TextDecoration.underline,
        decorationColor: Palette.vermilion,
        decorationThickness: 2.5,
      );
    }
    if (widget.savedWords.contains(word.toLowerCase())) return const TextStyle(backgroundColor: Palette.highlightA);
    return null;
  }

  @override
  Widget build(BuildContext context) {
    var word = 0;
    var capDone = !widget.dropCap;
    final spans = <InlineSpan>[];
    for (final token in _tokens) {
      final recognizer = token.isWord ? _recognizers[word++] : null;
      final style = token.isWord ? _wordStyle(token.text) : null;
      if (!capDone && token.isWord && token.text.length > 1) {
        capDone = true;
        spans.add(TextSpan(
          text: token.text.substring(0, 1),
          recognizer: recognizer,
          style: const TextStyle(fontFamily: Fonts.display, fontSize: 64, height: 1.0),
        ));
        spans.add(TextSpan(text: token.text.substring(1), recognizer: recognizer, style: style));
        continue;
      }
      spans.add(TextSpan(text: token.text, recognizer: recognizer, style: style));
    }
    return GestureDetector(
      onLongPress: widget.onLongPress,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        decoration: BoxDecoration(
          color: widget.highlighted ? Palette.highlightSoft : null,
          borderRadius: Palette.markerRadius,
        ),
        child: Text.rich(TextSpan(children: spans), style: Typo.articleBody),
      ),
    );
  }
}
