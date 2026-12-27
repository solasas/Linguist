import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../api/export.dart';
import '../../../core/widgets/romanized.dart';
import '../../../design/design.dart';
import '../reader_providers.dart';
import 'async_section.dart';
import 'labeled_text.dart';
import 'reader_sheet.dart';

/// Long-pressed sentence: what it means, a plain explanation, its key words and a pattern worth knowing.
class SentenceSheet extends ConsumerWidget {
  const SentenceSheet({super.key, required this.sentence, required this.text});

  final SentenceKey sentence;
  final String text;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SheetHeader('The sentence'),
        Text(text, style: Typo.display(22, color: Signal.textOnPaper, height: 1.2).fitting(text)),
        Romanized(text, style: Typo.body(15, height: 1.4, color: Signal.textOnPaperMuted)),
        AsyncSection<SentenceExplanation>(
          value: ref.watch(sentenceExplanationProvider(sentence)),
          onRetry: () => ref.invalidate(sentenceExplanationProvider(sentence)),
          skeletonLines: 7,
          data: (e) => _Explanation(explanation: e),
        ),
      ],
    );
  }
}

class _Explanation extends StatelessWidget {
  const _Explanation({required this.explanation});

  final SentenceExplanation explanation;

  @override
  Widget build(BuildContext context) {
    final grammar = explanation.grammarNote;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LabeledText(label: 'It means', text: explanation.translation, strong: true),
        LabeledText(label: 'Why', text: explanation.explanation),
        if (explanation.keyWords.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text('Words in it', style: Typo.body(14, color: Signal.textOnPaperMuted)),
          for (final k in explanation.keyWords)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Signal.paperRule))),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(
                  flex: 2,
                  child: Text('${k.word} (${k.lemma})', style: Typo.body(15, weight: 700, color: Signal.textOnPaper)),
                ),
                Expanded(
                  flex: 3,
                  child: Text([k.meaning, ?k.note].join(' — '), style: Typo.body(15, color: Signal.textOnPaperSoft)),
                ),
              ]),
            ),
        ],
        if (grammar != null) ...[
          LabeledText(label: 'Pattern: ${grammar.pattern}', text: grammar.explanation),
          const SizedBox(height: 6),
          Text(grammar.exampleFromSentence,
              style: Typo.body(15, color: Signal.textOnPaperSoft).copyWith(fontStyle: FontStyle.italic)),
        ],
      ],
    );
  }
}
