import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../api/export.dart';
import '../../../core/labels.dart';
import '../../../core/widgets/hindi_text.dart';
import '../../../core/widgets/snack.dart';
import '../../../design/design.dart';
import '../reader_providers.dart';
import '../reader_settings.dart';
import '../speech.dart';
import 'async_section.dart';
import 'reader_sheet.dart';
import 'save_word_button.dart';

/// The word sheet: "NEW WORD · C1", the article and the word, its parts with their meanings, "So it means",
/// other meanings, "Save to my words", "I know this word" and listen.
class WordSheet extends ConsumerWidget {
  const WordSheet({super.key, required this.word, required this.language});

  final WordKey word;
  final String language;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(wordMeaningProvider(word));
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      SheetHeader(['New word', ?value.value?.cefrLevel].join(' · ')),
      AsyncSection<WordMeaning>(
        value: value,
        onRetry: () => ref.invalidate(wordMeaningProvider(word)),
        data: (meaning) => _Meaning(word: word, meaning: meaning, language: language),
      ),
    ]);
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
    final article = articleFor(language, meaning.lemma, meaning.gender, partOfSpeech: meaning.partOfSpeech);
    final parts = meaning.parts ?? const <WordPart>[];
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const SizedBox(height: 6),
      Text.rich(
        TextSpan(children: [
          if (article != null) TextSpan(text: '$article  ', style: Typo.display(26, color: Signal.textOnPaperMuted)),
          TextSpan(text: ref.shown(meaning.lemma)),
        ]),
        key: const Key('word-lemma'),
        style: Typo.sheetWord.copyWith(color: Signal.textOnPaper).fitting(ref.shown(meaning.lemma)),
      ),
      ScriptLine(meaning.lemma, style: Typo.body(18, color: Signal.textOnPaperSoft)),
      if (word.surfaceForm != meaning.lemma) ...[
        const SizedBox(height: 4),
        HindiText('In the story: ${word.surfaceForm}', style: Typo.body(13, color: Signal.textOnPaperMuted)),
      ],
      if (parts.length > 1) ...[
        const SizedBox(height: 16),
        const Hairline(color: Signal.paperRule),
        const SizedBox(height: 14),
        Wrap(crossAxisAlignment: WrapCrossAlignment.start, spacing: 10, runSpacing: 10, children: [
          for (var i = 0; i < parts.length; i++) ...[
            if (i > 0)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text('+', style: Typo.body(18, color: Signal.textOnPaperMuted)),
              ),
            GlossWord(
              word: ref.shown(parts[i].text),
              gloss: parts[i].meaning,
              style: Typo.display(24, color: Signal.textOnPaper).fitting(ref.shown(parts[i].text)),
              glossStyle: Typo.body(14, color: Signal.textOnPaperMuted),
              ruleColor: Colors.transparent,
            ),
          ],
        ]),
        const SizedBox(height: 14),
        const Hairline(color: Signal.paperRule),
      ],
      const SizedBox(height: 14),
      Text('So it means', style: Typo.body(14, color: Signal.textOnPaperMuted)),
      const SizedBox(height: 2),
      HindiText(meaning.meaningInContext, key: const Key('word-meaning'),
          style: Typo.body(22, weight: 700, height: 1.25, color: Signal.textOnPaper)),
      if (meaning.otherMeanings.isNotEmpty) ...[
        const SizedBox(height: 6),
        HindiText('Also: ${meaning.otherMeanings.join(', ')}', style: Typo.body(14, color: Signal.textOnPaperMuted)),
      ],
      if (article != null) ...[
        const SizedBox(height: 6),
        Text('Goes with $article.', style: Typo.body(14, color: Signal.textOnPaperMuted)),
      ],
      const SizedBox(height: 18),
      SaveWordButton(
        articleId: word.articleId,
        sentenceId: word.sentenceId,
        surfaceForm: word.surfaceForm,
        lemma: meaning.lemma,
        easierKey: word.easierKey,
        trailing: SquareIconButton(
          key: const Key('speak-word'),
          icon: Icons.volume_up_outlined,
          tooltip: 'Listen to ${ref.shown(meaning.lemma)}',
          size: 54,
          onPaper: true,
          onPressed: () => _speak(context, ref),
        ),
      ),
    ]);
  }
}
