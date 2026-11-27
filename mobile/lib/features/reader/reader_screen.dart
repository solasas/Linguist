import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/saved_words.dart';
import '../../core/session_tracker.dart';
import '../../core/widgets/error_view.dart';
import '../../core/widgets/snack.dart';
import '../../design/design.dart';
import '../onboarding/profile_repository.dart';
import 'reader_article.dart';
import 'reader_providers.dart';
import 'reader_settings.dart';
import 'sheets/reader_sheet.dart';
import 'sheets/reading_settings_sheet.dart';
import 'sheets/sentence_sheet.dart';
import 'sheets/summary_sheet.dart';
import 'sheets/word_sheet.dart';
import 'speech.dart';
import 'widgets/article_header.dart';
import 'widgets/sentence_text.dart';
import 'widgets/sentence_translation.dart';
import 'widgets/start_lesson_button.dart';

/// The AI article reader.
class ReaderScreen extends ConsumerWidget {
  const ReaderScreen({super.key, required this.articleId});

  final int articleId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return switch (ref.watch(articleProvider(articleId))) {
      AsyncData(:final value) => _Reader(article: value),
      AsyncError(:final error) => Scaffold(
          appBar: AppBar(),
          body: ErrorView(
            error: error,
            fallback: 'Could not load the article.',
            onRetry: () => ref.invalidate(articleProvider(articleId)),
          ),
        ),
      _ => Scaffold(
          appBar: AppBar(),
          body: const Center(child: CircularProgressIndicator(color: Palette.ink, strokeWidth: 2)),
        ),
    };
  }
}

class _Reader extends ConsumerStatefulWidget {
  const _Reader({required this.article});

  final ReaderArticle article;

  @override
  ConsumerState<_Reader> createState() => _ReaderState();
}

class _ReaderState extends ConsumerState<_Reader> {
  int _current = 0; // sentence read aloud; set by tapping or long-pressing a sentence
  int? _highlighted; // long-pressed sentence
  ({int sentence, String word})? _tapped; // underlined while its card is open
  bool _speaking = false;

  ReaderArticle get article => widget.article;

  Future<void> _openWord(int index, String surfaceForm) async {
    setState(() {
      _current = index;
      _tapped = (sentence: index, word: surfaceForm);
    });
    final id = article.sentences[index].id;
    await showReaderSheet(
      context,
      WordSheet(word: (articleId: article.id, sentenceId: id, surfaceForm: surfaceForm), language: article.language),
    );
    if (mounted) setState(() => _tapped = null);
  }

  Future<void> _explainSentence(int index) async {
    setState(() {
      _current = index;
      _highlighted = index;
    });
    final sentence = article.sentences[index];
    await showReaderSheet(
      context,
      SentenceSheet(sentence: (articleId: article.id, sentenceId: sentence.id), text: sentence.text),
    );
    if (mounted) setState(() => _highlighted = null);
  }

  Future<void> _play() async {
    if (article.sentences.isEmpty) return;
    setState(() => _speaking = true);
    try {
      await ref.read(speechProvider).speak(
            article.sentences[_current].text,
            language: article.language,
            speed: ref.read(readerSettingsProvider).speed,
          );
    } catch (e) {
      if (mounted) showErrorSnack(context, e, fallback: "Read-aloud isn't available on this device.");
    } finally {
      if (mounted) setState(() => _speaking = false);
    }
  }

  Future<void> _stop() async {
    await ref.read(speechProvider).stop();
    if (mounted) setState(() => _speaking = false);
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(readerSettingsProvider);
    final saved = ref.watch(savedWordFormsProvider);
    final explanation = ref.watch(profileProvider).value?.explanationLanguage ?? 'en';
    final sentences = article.sentences;
    return SessionScope(
      kind: SessionKind.reading,
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(6, 8, Space.screenX, 8),
              child: Row(children: [
                IconButton(
                  tooltip: 'Back',
                  onPressed: () => context.pop(),
                  icon: const Icon(Icons.chevron_left, size: 30, color: Palette.ink),
                ),
                const Spacer(),
                RoundIconButton(
                  key: const Key('text-size'),
                  tooltip: 'Text size and speed',
                  label: 'Aa',
                  size: 52,
                  onPressed: () => showReaderSheet(context, const ReadingSettingsSheet()),
                ),
                const SizedBox(width: 8),
                RoundIconButton(
                  key: const Key('translation-mode'),
                  tooltip: settings.showTranslations ? 'Hide translations' : 'Show translations',
                  label: explanation.toUpperCase(),
                  filled: settings.showTranslations,
                  size: 52,
                  onPressed: () => ref.read(readerSettingsProvider.notifier).setShowTranslations(!settings.showTranslations),
                ),
                const SizedBox(width: 8),
                RoundIconButton(
                  key: const Key('play'),
                  tooltip: _speaking ? 'Stop' : 'Read sentence ${_current + 1} of ${sentences.length} aloud',
                  icon: _speaking ? Icons.stop : Icons.volume_up_outlined,
                  filled: _speaking,
                  size: 52,
                  onPressed: _speaking ? _stop : _play,
                ),
              ]),
            ),
            Expanded(
              child: MediaQuery(
                data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(settings.textScale)),
                child: ListView.builder(
                  key: const Key('reader-list'),
                  padding: const EdgeInsets.fromLTRB(Space.screenX, 8, Space.screenX, 40),
                  itemCount: sentences.length + 2,
                  itemBuilder: (context, i) {
                    if (i == 0) {
                      final header = ArticleHeader(
                        article: article,
                        onSummary: () => showReaderSheet(context, SummarySheet(articleId: article.id)),
                        onDiscuss: () => context.push('/chat?article=${article.id}'),
                      );
                      return sentences.isEmpty
                          ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              header,
                              Text('This article has no text to read yet.', key: const Key('reader-empty'), style: Typo.body),
                            ])
                          : header;
                    }
                    if (i == sentences.length + 1) return StartLessonButton(articleId: article.id);
                    final index = i - 1;
                    final sentence = sentences[index];
                    return Padding(
                      key: Key('sentence-${sentence.id}'),
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SentenceText(
                            text: sentence.text,
                            dropCap: index == 0,
                            savedWords: saved,
                            tappedWord: _tapped?.sentence == index ? _tapped!.word : null,
                            highlighted: _highlighted == index || (_speaking && _current == index),
                            onWordTap: (word) => _openWord(index, word),
                            onLongPress: () => _explainSentence(index),
                          ),
                          if (settings.showTranslations)
                            SentenceTranslation(sentence: (articleId: article.id, sentenceId: sentence.id)),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
