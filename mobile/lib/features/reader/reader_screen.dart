import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/session_tracker.dart';
import '../../core/widgets/error_view.dart';
import '../../core/widgets/snack.dart';
import 'reader_article.dart';
import 'reader_providers.dart';
import 'reader_settings.dart';
import 'sheets/reader_sheet.dart';
import 'sheets/sentence_sheet.dart';
import 'sheets/summary_sheet.dart';
import 'sheets/word_sheet.dart';
import 'speech.dart';
import 'widgets/article_header.dart';
import 'widgets/playback_bar.dart';
import 'widgets/reader_toolbar.dart';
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
        body: const Center(child: CircularProgressIndicator()),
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
  bool _speaking = false;

  ReaderArticle get article => widget.article;

  void _openWord(int index, String surfaceForm) {
    setState(() => _current = index);
    final id = article.sentences[index].id;
    showReaderSheet(context, WordSheet(word: (articleId: article.id, sentenceId: id, surfaceForm: surfaceForm)));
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
      await ref
          .read(speechProvider)
          .speak(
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
    final sentences = article.sentences;
    return SessionScope(
      kind: SessionKind.reading,
      child: Scaffold(
        appBar: AppBar(
          title: Text(article.source),
          actions: [
            IconButton(
              key: const Key('discuss-article-action'),
              tooltip: 'Discuss this article',
              icon: const Icon(Icons.forum_outlined),
              onPressed: () => context.push('/chat?article=${article.id}'),
            ),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(48),
            child: ReaderToolbar(
              language: article.language,
              onSummary: () => showReaderSheet(context, SummarySheet(articleId: article.id)),
            ),
          ),
        ),
        bottomNavigationBar: PlaybackBar(
          current: _current,
          total: sentences.length,
          speaking: _speaking,
          onPlay: _play,
          onStop: _stop,
        ),
        body: MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(settings.textScale)),
          child: ListView.builder(
            key: const Key('reader-list'),
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
            itemCount: sentences.length + 2,
            itemBuilder: (context, i) {
              if (i == 0) {
                return sentences.isEmpty
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ArticleHeader(article: article),
                          const Text("This article has no text to read yet.", key: Key('reader-empty')),
                        ],
                      )
                    : ArticleHeader(article: article);
              }
              if (i == sentences.length + 1) return StartLessonButton(articleId: article.id);
              final index = i - 1;
              final sentence = sentences[index];
              return Padding(
                key: Key('sentence-${sentence.id}'),
                padding: const EdgeInsets.only(bottom: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SentenceText(
                      text: sentence.text,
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
    );
  }
}
