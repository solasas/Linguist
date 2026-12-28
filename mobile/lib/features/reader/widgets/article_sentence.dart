import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/hindi_text.dart';
import '../../../design/design.dart';
import '../reader_article.dart';
import '../reader_providers.dart';
import '../reader_settings.dart';
import 'sentence_text.dart';
import 'sentence_translation.dart';

/// One sentence of the article. A too-hard one is replaced by its easier version when that arrives, with a mark
/// after it: tapping the mark switches between the easier version and the original.
class ArticleSentence extends ConsumerWidget {
  const ArticleSentence({
    super.key,
    required this.articleId,
    required this.sentence,
    required this.batch,
    required this.showOriginal,
    required this.onToggleOriginal,
    required this.tappedWord,
    required this.highlighted,
    required this.onWordTap,
    required this.onLongPress,
  });

  final int articleId;
  final ReaderSentence sentence;
  final int? batch; // of easierProvider; null when the sentence is not too hard
  final bool showOriginal;
  final VoidCallback onToggleOriginal;
  final String? tappedWord;
  final bool highlighted;
  final void Function(String word, String? easierKey) onWordTap;
  final VoidCallback onLongPress;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(readerSettingsProvider);
    EasierSentence? easier;
    if (settings.easier && batch != null) {
      easier = ref.watch(easierProvider((articleId: articleId, batch: batch!))).value?[sentence.id];
      ref.watch(easierProvider((articleId: articleId, batch: batch! + 1))); // have the next ones ready
    }
    final shown = showOriginal ? null : easier;
    final text = shown?.text ?? sentence.text;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      SentenceText(
        text: text,
        newWords: shown?.newWords ?? sentence.newWords,
        tappedWord: tappedWord,
        highlighted: highlighted,
        onWordTap: (word) => onWordTap(word, shown?.key),
        onLongPress: onLongPress,
        trailing: easier == null
            ? null
            : _OriginalMark(key: Key('original-${sentence.id}'), showsOriginal: showOriginal, onTap: onToggleOriginal),
      ),
      ScriptLine(text,
          padding: const EdgeInsets.fromLTRB(4, 0, 4, 8), style: Typo.body(15, height: 1.45, color: Signal.textMuted)),
      if (settings.showTranslations) SentenceTranslation(sentence: (articleId: articleId, sentenceId: sentence.id)),
    ]);
  }
}

class _OriginalMark extends StatelessWidget {
  const _OriginalMark({super.key, required this.showsOriginal, required this.onTap});

  final bool showsOriginal;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        label: showsOriginal ? 'Show easier sentence' : 'Show original sentence',
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(8, 4, 16, 4),
            child: Icon(Icons.swap_horiz, size: 20, color: showsOriginal ? Signal.signal : Signal.textMuted),
          ),
        ),
      );
}
