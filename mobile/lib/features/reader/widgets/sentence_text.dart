import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/hindi_english.dart';
import '../../../core/widgets/hindi_text.dart';
import '../../../design/design.dart';
import '../reader_providers.dart';
import '../tokenizer.dart';

/// One sentence: every word is tappable; a long press selects the whole sentence. Words probably new to the
/// learner ([newWords], offsets into [text]) get a 2px signal underline; the tapped word is filled signal.
class SentenceText extends ConsumerStatefulWidget {
  const SentenceText({
    super.key,
    required this.text,
    required this.highlighted,
    required this.onWordTap,
    required this.onLongPress,
    this.newWords = const [],
    this.tappedWord,
    this.trailing,
  });

  final String text;
  final bool highlighted;
  final ValueChanged<String> onWordTap;
  final VoidCallback onLongPress;
  final List<(int, int)> newWords;
  final String? tappedWord;
  final Widget? trailing; // after the last word

  @override
  ConsumerState<SentenceText> createState() => _SentenceTextState();
}

class _SentenceTextState extends ConsumerState<SentenceText> {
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

  bool _isNew(int start, int end) => widget.newWords.any((w) => start < w.$2 && end > w.$1);

  @override
  Widget build(BuildContext context) {
    final knownNow = ref.watch(knownNowProvider);
    var word = 0;
    var offset = 0;
    final spans = <InlineSpan>[];
    for (final token in _tokens) {
      final start = offset;
      offset += token.text.length;
      if (!token.isWord) {
        spans.add(TextSpan(text: ref.shown(token.text)));
        continue;
      }
      final recognizer = _recognizers[word++];
      final shown = ref.shown(token.text, sentence: word == 1);
      // "news" or "BBC" in English letters is nothing new to learn
      final english = shown != token.text && englishSpelling(token.text) != null;
      final TextStyle? style;
      if (token.text == widget.tappedWord) {
        style = const TextStyle(backgroundColor: Signal.signal, color: Signal.ink);
      } else if (!english && !knownNow.contains(token.text.toLowerCase()) && _isNew(start, offset)) {
        style = const TextStyle(
          color: Signal.text,
          decoration: TextDecoration.underline,
          decorationColor: Signal.signal,
          decorationThickness: 2,
        );
      } else {
        style = null;
      }
      spans.add(TextSpan(text: shown, recognizer: recognizer, style: style));
    }
    if (widget.trailing != null) {
      spans.add(WidgetSpan(alignment: PlaceholderAlignment.middle, child: widget.trailing!));
    }
    return GestureDetector(
      onLongPress: widget.onLongPress,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        color: widget.highlighted ? Signal.inkRaised : null,
        child: Text.rich(TextSpan(children: spans), style: Typo.articleBody),
      ),
    );
  }
}
