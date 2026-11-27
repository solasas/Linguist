import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../api/export.dart';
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
        Text(text, style: Theme.of(context).textTheme.titleMedium),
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
            ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              title: Text('${k.word} (${k.lemma})'),
              subtitle: Text([k.meaning, ?k.note].join(' — ')),
            ),
        ],
        if (grammar != null) ...[
          LabeledText(label: 'Grammar: ${grammar.pattern}', text: grammar.explanation),
          Text(grammar.exampleFromSentence, style: const TextStyle(fontStyle: FontStyle.italic)),
        ],
      ],
    );
  }
}
