import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/api/export.dart';
import 'package:linguist/features/onboarding/profile.dart';
import 'package:linguist/features/reader/reader_article.dart';

import '../../app_harness.dart';
import '../../fakes.dart';
import '../../reader_fakes.dart';

const sharing = Profile(
  explanationLanguage: 'en',
  targetLanguage: 'de',
  cefrLevel: 'B1',
  interests: ['science'],
  dailyGoalMinutes: 10,
  shareTaps: true,
);

ReaderArticle article({List<ReaderSentence>? sentences, List<({int sentenceId, String surfaceForm})> preload = const []}) =>
    ReaderArticle(
      id: 1,
      title: 'Bahn wird teurer',
      language: 'de',
      source: 'Tagesschau',
      sentences: sentences ?? testReaderArticle.sentences,
      preload: preload,
    );

void main() {
  late FakeReaderRepository reader;

  Future<void> openReader(WidgetTester tester, {Profile profile = sharing, void Function()? setUp}) async {
    reader = FakeReaderRepository();
    setUp?.call();
    await tester.pumpWidget(app(
        profiles: FakeProfileRepository(stored: profile), feed: FakeFeedRepository(total: 1), reader: reader));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('article-1')));
    await tester.pumpAndSettle();
  }

  Future<void> wait(WidgetTester tester, int seconds) async {
    for (var i = 0; i < seconds; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
  }

  Future<void> leave(WidgetTester tester) async {
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
  }

  List<int> seen() => [for (final r in reader.readings) ...r.seenSentenceIds];
  List<String> taps() => [for (final r in reader.readings) for (final t in r.taps) '${t.sentenceId} ${t.surfaceForm}'];

  group('recording', () {
    testWidgets('sentences on screen for two seconds and tapped words are sent on leaving', (tester) async {
      await openReader(tester);
      await tester.tapOnText(find.textRange.ofSubstring('Preise'));
      await tester.pumpAndSettle();
      await tester.tapAt(const Offset(20, 20));
      await tester.pumpAndSettle();
      await wait(tester, 3);
      await leave(tester);
      expect(taps(), ['11 Preise']);
      expect(seen(), unorderedEquals([12, 13])); // 11 is counted by the backend with the tap
    });

    testWidgets('nothing is recorded without the learner agreeing', (tester) async {
      await openReader(tester, profile: learner);
      await tester.tapOnText(find.textRange.ofSubstring('Preise'));
      await tester.pumpAndSettle();
      await tester.tapAt(const Offset(20, 20));
      await tester.pumpAndSettle();
      await wait(tester, 20);
      await leave(tester);
      expect(reader.readings, isEmpty);
    });

    testWidgets('a glance, or text below the screen, does not count as seen', (tester) async {
      await openReader(tester, setUp: () => reader.articleToReturn = article(sentences: [
            for (var i = 1; i <= 60; i++) ReaderSentence(id: i, text: 'Satz Nummer $i ist hier zu lesen.'),
          ]));
      await wait(tester, 1);
      await tester.drag(find.byKey(const Key('reader-list')), const Offset(0, -1000));
      await tester.pumpAndSettle();
      await wait(tester, 3);
      await leave(tester);
      expect(seen(), isNotEmpty);
      expect(seen(), isNot(contains(1)));
      expect(seen(), isNot(contains(60)));
    });

    testWidgets('an easier version does not count as the original', (tester) async {
      await openReader(tester, setUp: () {
        reader.articleToReturn = article(sentences: const [
          ReaderSentence(id: 11, text: 'Die Bahn erhöht die Preise.', tooHard: true),
          ReaderSentence(id: 12, text: 'Viele Kunden sind verärgert.'),
        ]);
        reader.easierById = const {11: EasierSentence(text: 'Die Bahn wird teurer.', key: 'k')};
      });
      await tester.tapOnText(find.textRange.ofSubstring('teurer.'));
      await tester.pumpAndSettle();
      await tester.tapAt(const Offset(20, 20));
      await tester.pumpAndSettle();
      await wait(tester, 3);
      await leave(tester);
      expect(seen(), [12]);
      expect(taps(), isEmpty);
    });

    testWidgets('a batch that fails is sent again', (tester) async {
      await openReader(tester, setUp: () => reader.failReading = true);
      await wait(tester, 16);
      expect(reader.readings, isEmpty);
      reader.failReading = false;
      await wait(tester, 15);
      expect(seen(), unorderedEquals([11, 12, 13]));
      await leave(tester);
      expect(reader.readings, hasLength(1));
    });
  });

  group('preloading', () {
    const words = [(sentenceId: 12, surfaceForm: 'verärgert'), (sentenceId: 11, surfaceForm: 'Preise')];

    testWidgets('likely words are fetched in advance, so tapping one asks nothing', (tester) async {
      await openReader(tester, profile: learner, setUp: () => reader.articleToReturn = article(preload: words));
      expect(reader.calls.where((c) => c.startsWith('word')), ['word 12 verärgert', 'word 11 Preise']);
      reader.hold = Completer<void>(); // any new request would hang
      await tester.tapOnText(find.textRange.ofSubstring('Preise'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('word-meaning')), findsOneWidget);
    });

    testWidgets('all are asked for at once, and a tap waits for the same request', (tester) async {
      final answers = Completer<void>();
      await openReader(tester, profile: learner, setUp: () {
        reader.articleToReturn = article(preload: words);
        reader.hold = answers; // no answer yet
      });
      expect(reader.calls.where((c) => c.startsWith('word')), ['word 12 verärgert', 'word 11 Preise']);
      await tester.tapOnText(find.textRange.ofSubstring('Preise'));
      await tester.pump(const Duration(seconds: 1));
      expect(find.byKey(const Key('word-meaning')), findsNothing);
      answers.complete();
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('word-meaning')), findsOneWidget);
      expect(reader.calls.where((c) => c.startsWith('word')), hasLength(2));
    });

    testWidgets('one failure does not stop the others, and a tap still works', (tester) async {
      await openReader(tester, profile: learner, setUp: () {
        reader.articleToReturn = article(preload: words);
        reader.failWord = true;
      });
      expect(reader.calls.where((c) => c.startsWith('word')), ['word 12 verärgert', 'word 11 Preise']);
      await tester.tapOnText(find.textRange.ofSubstring('verärgert'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('word-meaning')), findsOneWidget);
      expect(reader.calls.where((c) => c == 'word 12 verärgert'), hasLength(2)); // only the failed one again
      expect(reader.calls.where((c) => c == 'word 11 Preise'), hasLength(1));
    });

    test('only words that can be tapped as they are', () {
      final view = ArticleView(id: 1, sentences: const [SentenceView(id: 5, text: 'Das E-Auto fährt.')], preload: const [
        PreloadWord(sentenceId: 5, surfaceForm: 'Auto'),
        PreloadWord(sentenceId: 5, surfaceForm: 'fährt'),
        PreloadWord(sentenceId: 6, surfaceForm: 'fährt'),
      ]);
      expect(ReaderArticle.fromApi(view).preload, [(sentenceId: 5, surfaceForm: 'fährt')]);
    });
  });
}
