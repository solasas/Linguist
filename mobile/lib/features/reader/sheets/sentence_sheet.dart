import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../api/export.dart';
import '../../../design/design.dart';
import '../reader_providers.dart';
import 'async_section.dart';
import 'labeled_text.dart';

/// Long-pressed sentence: translation, explanation, key words and grammar note.
class SentenceSheet extends ConsumerWidget {
  const SentenceSheet({super.key, required this.sentence, required this.text});

  final SentenceKey sentence;
  final String text;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Kicker('The sentence', color: Palette.onInkMuted),
        const SizedBox(height: 8),
        Text(text, style: Typo.tutorBody.copyWith(color: Palette.onInk, fontSize: 22)),
        const SizedBox(height: 8),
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
        LabeledText(label: 'Translation', text: explanation.translation),
        LabeledText(label: 'Explanation', text: explanation.explanation),
        if (explanation.keyWords.isNotEmpty) ...[
          const LabeledText(label: 'Key words', text: ''),
          for (final k in explanation.keyWords)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('${k.word} (${k.lemma})', style: Typo.listWord.copyWith(color: Palette.onInk, fontSize: 22)),
                Text([k.meaning, ?k.note].join(' — '), style: Typo.body.copyWith(color: Palette.onInkMuted)),
              ]),
            ),
        ],
        if (grammar != null) ...[
          LabeledText(label: 'Grammar: ${grammar.pattern}', text: grammar.explanation),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.only(left: 16),
            decoration: const BoxDecoration(border: Border(left: BorderSide(color: Palette.highlightB, width: 3))),
            child: Text(grammar.exampleFromSentence,
                style: Typo.tutorBody.copyWith(color: Palette.onInk, fontSize: 18, fontStyle: FontStyle.italic)),
          ),
        ],
      ],
    );
  }
}
