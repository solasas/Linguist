import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../api/export.dart';
import '../../../core/labels.dart';
import '../../../core/widgets/snack.dart';
import '../../../design/design.dart';
import '../../feed/widgets/cefr_badge.dart';
import '../reader_providers.dart';
import '../reader_settings.dart';
import '../speech.dart';
import 'async_section.dart';
import 'labeled_text.dart';
import 'save_word_button.dart';

/// The ink word card: part of speech, gender, level, the word with its article, meaning here, other meanings,
/// an example, "Save to my words" and a speaker.
class WordSheet extends ConsumerWidget {
  const WordSheet({super.key, required this.word, required this.language});

  final WordKey word;
  final String language;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncSection<WordMeaning>(
      value: ref.watch(wordMeaningProvider(word)),
      onRetry: () => ref.invalidate(wordMeaningProvider(word)),
      data: (meaning) => _Meaning(word: word, meaning: meaning, language: language),
    );
  }
}

class _Meaning extends ConsumerWidget {
  const _Meaning({required this.word, required this.meaning, required this.language});

  final WordKey word;
  final WordMeaning meaning;
  final String language;

  Future<void> _speak(BuildContext context, WidgetRef ref) async {
    try {
      await ref.read(speechProvider).speak(meaning.lemma, language: language, speed: ref.read(readerSettingsProvider).speed);
    } catch (e) {
      if (context.mounted) showErrorSnack(context, e, fallback: "Read-aloud isn't available on this device.");
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gender = meaning.gender;
    final article = definiteArticle(language, gender, partOfSpeech: meaning.partOfSpeech);
    final seenAs = word.surfaceForm != meaning.lemma ? 'seen as “${word.surfaceForm}”' : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(children: [
          Expanded(
            child: Text([meaning.partOfSpeech, ?gender].join(' · ').toUpperCase(),
                semanticsLabel: [meaning.partOfSpeech, ?gender, ?seenAs].join(', '),
                style: Typo.micro.copyWith(color: Palette.onInkMuted, fontSize: 12, letterSpacing: 1.6)),
          ),
          CefrBadge(level: meaning.cefrLevel, color: Palette.coralOnInk),
        ]),
        if (seenAs != null)
          Text(seenAs.toUpperCase(), style: Typo.micro.copyWith(color: Palette.onInkMuted, fontSize: 11)),
        const SizedBox(height: 10),
        Text.rich(
          TextSpan(children: [
            if (article != null)
              TextSpan(text: '$article ', style: const TextStyle(color: Palette.coralOnInk, fontStyle: FontStyle.italic)),
            TextSpan(text: meaning.lemma),
          ]),
          style: Typo.headlineL.copyWith(color: Palette.onInk, fontSize: 44),
        ),
        const SizedBox(height: 14),
        Text(meaning.meaningInContext,
            style: Typo.button.copyWith(fontSize: 22, fontWeight: FontWeight.w700, color: Palette.onInk)),
        if (meaning.otherMeanings.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text('Also: ${meaning.otherMeanings.join(', ')}', style: Typo.body.copyWith(color: Palette.onInkMuted, fontSize: 16)),
        ],
        const SizedBox(height: 18),
        ExampleBlock(sentence: meaning.example.sentence, translation: meaning.example.translation),
        const SizedBox(height: 22),
        SaveWordButton(
          articleId: word.articleId,
          sentenceId: word.sentenceId,
          surfaceForm: word.surfaceForm,
          lemma: meaning.lemma,
          trailing: RoundIconButton(
            key: const Key('speak-word'),
            tooltip: 'Pronounce ${meaning.lemma}',
            icon: Icons.volume_up_outlined,
            onInk: true,
            size: 60,
            onPressed: () => _speak(context, ref),
          ),
        ),
      ],
    );
  }
}
