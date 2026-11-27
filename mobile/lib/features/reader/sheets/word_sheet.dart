import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../api/export.dart';
import '../../feed/widgets/cefr_badge.dart';
import '../reader_providers.dart';
import 'async_section.dart';
import 'labeled_text.dart';
import 'save_word_button.dart';

/// Tapped word: lemma, part of speech, meaning in context, example, and "Save word".
class WordSheet extends ConsumerWidget {
  const WordSheet({super.key, required this.word});

  final WordKey word;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(word.surfaceForm, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        AsyncSection<WordMeaning>(
          value: ref.watch(wordMeaningProvider(word)),
          onRetry: () => ref.invalidate(wordMeaningProvider(word)),
          data: (meaning) => _Meaning(word: word, meaning: meaning),
        ),
      ],
    );
  }
}

class _Meaning extends StatelessWidget {
  const _Meaning({required this.word, required this.meaning});

  final WordKey word;
  final WordMeaning meaning;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final gender = meaning.gender;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: Text(meaning.lemma, style: text.titleMedium)),
            CefrBadge(level: meaning.cefrLevel),
          ],
        ),
        Text([meaning.partOfSpeech, ?gender].join(' · '), style: text.bodySmall),
        LabeledText(label: 'Meaning here', text: meaning.meaningInContext),
        if (meaning.otherMeanings.isNotEmpty)
          LabeledText(label: 'Other meanings', text: meaning.otherMeanings.join(', ')),
        LabeledText(label: 'Example', text: meaning.example.sentence, italic: true),
        Text(meaning.example.translation),
        const SizedBox(height: 16),
        SaveWordButton(
          articleId: word.articleId,
          sentenceId: word.sentenceId,
          surfaceForm: word.surfaceForm,
          lemma: meaning.lemma,
        ),
      ],
    );
  }
}
