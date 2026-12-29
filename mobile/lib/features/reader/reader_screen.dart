import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../api/export.dart';
import '../../core/labels.dart';
import '../../core/session_tracker.dart';
import '../../core/widgets/error_view.dart';
import '../../core/widgets/hindi_text.dart';
import '../../core/widgets/snack.dart';
import '../../design/design.dart';
import '../feed/feed_controller.dart';
import '../onboarding/profile_repository.dart';
import 'reader_article.dart';
import 'reader_providers.dart';
import 'reader_repository.dart';
import 'reader_settings.dart';
import 'reading_tracker.dart';
import 'sheets/reader_sheet.dart';
import 'sheets/reading_settings_sheet.dart';
import 'sheets/sentence_sheet.dart';
import 'sheets/summary_sheet.dart';
import 'sheets/versions_sheet.dart';
import 'sheets/word_sheet.dart';
import 'speech.dart';
import 'widgets/article_sentence.dart';
import 'widgets/start_lesson_button.dart';

/// The AI article reader.
class ReaderScreen extends ConsumerWidget {
  const ReaderScreen({super.key, required this.articleId});

  final int articleId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // The backend now counts the article as opened, so the feed behind this screen is out of date.
    ref.listen(articleProvider(articleId), (_, next) {
      if (next is AsyncData) ref.read(feedControllerProvider.notifier).articleOpened();
    });
    return switch (ref.watch(articleProvider(articleId))) {
      AsyncData(:final value) => _Reader(article: value),
      AsyncError(:final error) => Scaffold(
          body: SafeArea(
            child: Column(children: [
              const _BackRow(),
              Expanded(
                child: ErrorView(
                  error: error,
                  fallback: 'Could not load the article.',
                  onRetry: () => ref.invalidate(articleProvider(articleId)),
                ),
              ),
            ]),
          ),
        ),
      _ => const Scaffold(
          body: SafeArea(child: Column(children: [_BackRow(), Expanded(child: Center(child: CircularProgressIndicator(strokeWidth: 2)))])),
        ),
    };
  }
}

class _BackRow extends StatelessWidget {
  const _BackRow();

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(Space.screen, 12, Space.screen, 0),
        child: Row(children: [
          SquareIconButton(icon: Icons.arrow_back, align: Alignment.centerLeft, tooltip: 'Back', onPressed: () => context.pop()),
        ]),
      );
}

class _Reader extends ConsumerStatefulWidget {
  const _Reader({required this.article});

  final ReaderArticle article;

  @override
  ConsumerState<_Reader> createState() => _ReaderState();
}

class _ReaderState extends ConsumerState<_Reader> {
  final _scroll = ScrollController();
  double _read = 0; // reading progress, 0–1
  int _current = 0; // sentence read aloud; set by tapping or long-pressing a sentence
  int? _highlighted; // long-pressed sentence
  ({int sentence, String word})? _tapped; // filled signal while its sheet is open
  bool _speaking = false;
  final _originals = <int>{}; // sentences switched back to the original
  late final Map<int, int> _batches = _easierBatches(); // too-hard sentence id → its easierProvider batch

  ReadingTracker? _tracker; // null unless the learner shares what they look up

  ReaderArticle get article => widget.article;

  Map<int, int> _easierBatches() {
    final hard = [for (final s in article.sentences) if (s.tooHard) s.id];
    return {for (var i = 0; i < hard.length; i++) hard[i]: i ~/ easierBatch};
  }

  /// The text on screen for a sentence, which is what Listen reads.
  String _shownText(ReaderSentence sentence) {
    final batch = _batches[sentence.id];
    if (batch == null || _originals.contains(sentence.id) || !ref.read(readerSettingsProvider).easier) {
      return sentence.text;
    }
    return ref.read(easierProvider((articleId: article.id, batch: batch))).value?[sentence.id]?.text ?? sentence.text;
  }

  /// The line under the title: what the marks mean, and whether easier sentences are on their way.
  String _hint({required bool hasNewWords}) {
    final words = hasNewWords ? 'Yellow line = new word. Tap it.' : 'Tap any word. Hold a sentence to explain it.';
    if (_batches.isEmpty || !ref.watch(readerSettingsProvider).easier) return words;
    return switch (ref.watch(easierProvider((articleId: article.id, batch: 0)))) {
      AsyncData(:final value) when value.isNotEmpty => '$words\n⇄ = made easier for you. Tap it for the original.',
      AsyncData() => words,
      AsyncError() => "$words\nHard sentences couldn't be made easier right now.",
      _ => '$words\nMaking hard sentences easier…',
    };
  }

  /// Asks for the explanations of the words the learner will probably tap, all at once, so those sheets open at once.
  /// A tap on a word still on its way waits for the same request; one that failed is asked again on a tap.
  Future<void> _preload() async {
    final container = ProviderScope.containerOf(context, listen: false);
    await Future.wait([
      for (final word in article.preload)
        () async {
          final meaning = wordMeaningProvider(
              (articleId: article.id, sentenceId: word.sentenceId, surfaceForm: word.surfaceForm, easierKey: null));
          try {
            await container.read(meaning.future);
          } catch (_) {
            container.invalidate(meaning); // so a tap does not find the old error
          }
        }(),
    ]);
  }

  @override
  void initState() {
    super.initState();
    if (ref.read(profileProvider).value?.shareTaps ?? false) {
      _tracker = ReadingTracker(
        repository: ref.read(readerRepositoryProvider),
        articleId: article.id,
        isReading: () => mounted && (ModalRoute.of(context)?.isCurrent ?? true),
        isOriginal: (id) => article.sentences.any((s) => s.id == id && _shownText(s) == s.text),
      )..start();
    }
    unawaited(_preload());
    _scroll.addListener(() {
      final max = _scroll.position.maxScrollExtent;
      final value = max <= 0 ? 1.0 : (_scroll.offset / max).clamp(0.0, 1.0);
      if ((value - _read).abs() > 0.01) setState(() => _read = value);
    });
  }

  @override
  void dispose() {
    _tracker?.dispose();
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _openWord(int index, String surfaceForm, String? easierKey) async {
    setState(() {
      _current = index;
      _tapped = (sentence: index, word: surfaceForm);
    });
    final id = article.sentences[index].id;
    if (easierKey == null) _tracker?.tapped(id, surfaceForm);
    await showReaderSheet(
      context,
      WordSheet(word: (articleId: article.id, sentenceId: id, surfaceForm: surfaceForm, easierKey: easierKey),
          language: article.language),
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

  /// Takes this article's place, so Back still leads to the feed.
  void _openVersion(int id) => context.pushReplacement('/articles/$id');

  String _versionsLabel(List<StoryVersion> versions) {
    final easiest = versions.first;
    return easiest.id == article.id
        ? 'In ${versions.length} sources. This is the easiest for you.'
        : 'In ${versions.length} sources. Easiest for you: ${easiest.source ?? ''}';
  }

  Future<void> _play() async {
    if (article.sentences.isEmpty) return;
    setState(() => _speaking = true);
    try {
      await ref.read(speechProvider).speak(
            _shownText(article.sentences[_current]),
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
    final explanation = ref.watch(profileProvider).value?.explanationLanguage ?? 'en';
    final sentences = article.sentences;
    final versions = ref.watch(versionsProvider(article.id)).value ?? const [];
    final hasNewWords = sentences.any((s) => s.newWords.isNotEmpty);
    final label = [article.source, ?article.cefrEstimate, '${article.readingMinutes} min'].join(' · ');
    return SessionScope(
      kind: SessionKind.reading,
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(Space.screen, 12, Space.screen, 12),
              child: Row(children: [
                SquareIconButton(icon: Icons.arrow_back, align: Alignment.centerLeft, tooltip: 'Back', onPressed: () => context.pop()),
                const SizedBox(width: 12),
                Expanded(child: Label(label, textAlign: TextAlign.center)),
                const SizedBox(width: 12),
                SquareIconButton(
                  key: const Key('text-size'),
                  icon: Icons.text_fields,
                  tooltip: 'Reading settings',
                  onPressed: () => showReaderSheet(context, ReadingSettingsSheet(
                      explanationLanguage: languageName(explanation), articleLanguage: article.language)),
                  child: Text('Aa', style: Typo.body(16, weight: 700)),
                ),
                const SizedBox(width: 8),
                SquareIconButton(
                  key: const Key('play'),
                  align: Alignment.centerRight,
                  icon: _speaking ? Icons.stop : Icons.volume_up_outlined,
                  tooltip: _speaking ? 'Stop' : 'Listen to sentence ${_current + 1} of ${sentences.length}',
                  onPressed: _speaking ? _stop : _play,
                ),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Space.screen),
              child: ProgressLine(value: _read, height: 2, label: 'Reading progress'),
            ),
            Expanded(
              child: MediaQuery(
                data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(settings.textScale)),
                child: ListView.builder(
                  key: const Key('reader-list'),
                  controller: _scroll,
                  padding: const EdgeInsets.fromLTRB(Space.screen - 4, 22, Space.screen - 4, 32),
                  itemCount: sentences.length + 2,
                  itemBuilder: (context, i) {
                    if (i == 0) {
                      return Padding(
                        padding: const EdgeInsets.fromLTRB(4, 0, 4, 16),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          HindiText(article.title, sentence: true, style: Typo.articleTitle),
                          ScriptLine(article.title, style: Typo.body(15, height: 1.4, color: Signal.textMuted)),
                          if (sentences.isEmpty) ...[
                            const SizedBox(height: 16),
                            Text('This article has no text to read yet.', key: const Key('reader-empty'), style: Typo.bodyText),
                          ] else ...[
                            const SizedBox(height: 10),
                            Text(_hint(hasNewWords: hasNewWords), key: const Key('reader-hint'),
                                style: Typo.body(13, height: 1.5, color: Signal.textMuted)),
                          ],
                          if (versions.length > 1)
                            TextButton(
                              key: const Key('versions'),
                              style: TextButton.styleFrom(padding: EdgeInsets.zero, alignment: Alignment.centerLeft),
                              onPressed: () => showReaderSheet(
                                  context, VersionsSheet(articleId: article.id, onOpen: _openVersion)),
                              child: Row(mainAxisSize: MainAxisSize.min, children: [
                                Flexible(child: Text(_versionsLabel(versions), style: Typo.body(14, weight: 700))),
                                const Icon(Icons.chevron_right, size: 20, color: Signal.textMuted),
                              ]),
                            ),
                        ]),
                      );
                    }
                    if (i == sentences.length + 1) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: StartLessonButton(
                          articleId: article.id,
                          onSummary: () => showReaderSheet(context, SummarySheet(articleId: article.id)),
                          onOpenVersion: _openVersion,
                        ),
                      );
                    }
                    final index = i - 1;
                    final sentence = sentences[index];
                    return Padding(
                      key: Key('sentence-${sentence.id}'),
                      padding: const EdgeInsets.only(bottom: 4),
                      child: ArticleSentence(
                        key: _tracker?.keyFor(sentence.id),
                        articleId: article.id,
                        sentence: sentence,
                        batch: _batches[sentence.id],
                        showOriginal: _originals.contains(sentence.id),
                        onToggleOriginal: () => setState(() =>
                            _originals.remove(sentence.id) || _originals.add(sentence.id)),
                        tappedWord: _tapped?.sentence == index ? _tapped!.word : null,
                        highlighted: _highlighted == index || (_speaking && _current == index),
                        onWordTap: (word, easierKey) => _openWord(index, word, easierKey),
                        onLongPress: () => _explainSentence(index),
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
