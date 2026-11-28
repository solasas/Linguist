import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/design/design.dart';

import '../../app_harness.dart';
import '../../fakes.dart';
import '../../reader_fakes.dart';

void main() {
  late FakeReaderRepository reader;
  late FakeSpeech speech;

  /// Starts on the feed and taps the article card, like a learner would.
  Future<void> openReader(WidgetTester tester) async {
    reader = FakeReaderRepository();
    speech = FakeSpeech();
    await tester.pumpWidget(app(
      profiles: FakeProfileRepository(stored: learner),
      feed: FakeFeedRepository(total: 1),
      reader: reader,
      speech: speech,
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('article-1')));
    await tester.pumpAndSettle();
  }

  Future<void> tapWord(WidgetTester tester, String word) async {
    await tester.tapOnText(find.textRange.ofSubstring(word));
  }

  Future<void> closeSheet(WidgetTester tester) async {
    await tester.tapAt(const Offset(20, 20));
    await tester.pumpAndSettle();
  }

  /// Lets a sheet open while an answer is pending (skeletons pulse, so pumpAndSettle would never return).
  Future<void> pumpSheet(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
  }

  int count(String call) => reader.calls.where((c) => c == call).length;

  testWidgets('renders the article sentence by sentence with a lesson button at the end', (tester) async {
    await openReader(tester);
    expect(find.text('Bahn wird teurer'), findsOneWidget);
    expect(find.textContaining('Viele Kunden sind verärgert.', findRichText: true), findsOneWidget);
    await tester.scrollUntilVisible(find.byKey(const Key('start-lesson')), 300,
        scrollable: find.descendant(of: find.byKey(const Key('reader-list')), matching: find.byType(Scrollable)));
    expect(find.byKey(const Key('start-lesson')), findsOneWidget);
  });

  testWidgets('tapping a word shows a skeleton, then the meaning; a re-tap is instant', (tester) async {
    await openReader(tester);
    reader.hold = Completer<void>();

    await tapWord(tester, 'Preise');
    await pumpSheet(tester);
    expect(find.byKey(const Key('skeleton')), findsOneWidget);

    reader.hold!.complete();
    await tester.pumpAndSettle();
    expect(find.text('der  Preis', findRichText: true), findsOneWidget);
    expect(find.text('NEW WORD · A2'), findsOneWidget);
    expect(find.text('price'), findsOneWidget);
    expect(find.text('Goes with der.'), findsOneWidget);

    await closeSheet(tester);
    reader.hold = Completer<void>(); // would block a second request
    await tapWord(tester, 'Preise');
    await pumpSheet(tester);
    expect(find.byKey(const Key('skeleton')), findsNothing);
    expect(find.text('price'), findsOneWidget);
    expect(count('word 11 Preise'), 1);
  });

  testWidgets('a failed word lookup can be retried', (tester) async {
    await openReader(tester);
    reader.failWord = true;
    await tapWord(tester, 'Kunden');
    await tester.pumpAndSettle();
    expect(find.text('The AI service returned an invalid result. Please try again.'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(find.text('price'), findsOneWidget);
    expect(count('word 12 Kunden'), 2);
  });

  testWidgets('"Save word" saves once and remembers it', (tester) async {
    await openReader(tester);
    await tapWord(tester, 'Preise');
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('save-word')));
    await tester.pumpAndSettle();

    expect(find.text('✓ Saved to my words'), findsOneWidget);
    final request = reader.saved.single;
    expect((request.sourceContentItemId, request.sentenceId, request.surfaceForm, request.lemma), (1, 11, 'Preise', 'Preis'));

    await closeSheet(tester);
    await tapWord(tester, 'Preise');
    await tester.pumpAndSettle();
    expect(find.text('✓ Saved to my words'), findsOneWidget);
  });

  testWidgets('saving explains words that are already saved or cannot be saved', (tester) async {
    await openReader(tester);
    reader.saveStatus = 422;
    await tapWord(tester, 'erhöht');
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('save-word')));
    await tester.pumpAndSettle();
    expect(find.text('"erhöht" is not in the vocabulary list'), findsOneWidget);

    reader.saveStatus = 409;
    await tester.tap(find.byKey(const Key('save-word')));
    await tester.pumpAndSettle();
    expect(find.text('✓ Saved to my words'), findsOneWidget);
  });

  testWidgets('long-press highlights the sentence and explains it', (tester) async {
    await openReader(tester);
    BoxDecoration decorationOf(int id) => tester
            .widget<AnimatedContainer>(
                find.descendant(of: find.byKey(Key('sentence-$id')), matching: find.byType(AnimatedContainer)))
            .decoration as BoxDecoration? ??
        const BoxDecoration();

    await tester.longPress(find.byKey(const Key('sentence-12')));
    await tester.pumpAndSettle();

    expect(decorationOf(12).color, Signal.inkRaised);
    expect(decorationOf(11).color, isNull);
    expect(find.text('Translation of 12'), findsOneWidget);
    expect(find.text('Explanation of 12'), findsOneWidget);
    expect(find.text('Kunden (Kunde)'), findsOneWidget);
    expect(find.text('Pattern: Plural nouns'), findsOneWidget);

    await closeSheet(tester);
    expect(decorationOf(12).color, isNull);
  });

  testWidgets('translation mode loads translations lazily and reuses them', (tester) async {
    await openReader(tester);
    expect(reader.calls.where((c) => c.startsWith('explain')), isEmpty);
    await tester.tap(find.byKey(const Key('text-size'))); // the Aa sheet
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('translation-mode')));
    await tester.pumpAndSettle();
    await closeSheet(tester);
    for (final id in [11, 12, 13]) {
      expect(find.text('Translation of $id'), findsOneWidget);
    }

    await tester.longPress(find.textContaining('Viele Kunden', findRichText: true));
    await pumpSheet(tester);
    expect(find.text('Explanation of 12'), findsOneWidget); // already in memory
    expect(count('explain 12'), 1);
  });

  testWidgets('summary opens in a sheet', (tester) async {
    await openReader(tester);
    await tester.scrollUntilVisible(find.byKey(const Key('summary')), 300,
        scrollable: find.descendant(of: find.byKey(const Key('reader-list')), matching: find.byType(Scrollable)));
    await tester.tap(find.byKey(const Key('summary')));
    await tester.pumpAndSettle();
    expect(find.text('Rail fares go up.'), findsOneWidget);
    expect(find.text('Die Bahn wird teurer.'), findsOneWidget);
  });

  testWidgets('text size changes the reading text scale', (tester) async {
    await openReader(tester);
    double scale() => MediaQuery.textScalerOf(tester.element(find.byKey(const Key('reader-list')))).scale(10);
    expect(scale(), 10);

    await tester.tap(find.byKey(const Key('text-size')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('text-size-Large')));
    await tester.pumpAndSettle();
    expect(scale(), closeTo(12, 0.001));
  });

  testWidgets('play reads the current sentence aloud in the article language at the chosen speed', (tester) async {
    await openReader(tester);
    await tester.tap(find.byKey(const Key('play')));
    await tester.pumpAndSettle();
    expect(speech.spoken.single, (text: 'Die Bahn erhöht die Preise.', language: 'de', speed: 1.0));

    await tapWord(tester, 'Kunden'); // makes sentence 2 the current one
    await tester.pumpAndSettle();
    await closeSheet(tester);
    expect(find.byTooltip('Listen to sentence 2 of 3'), findsOneWidget);

    await tester.tap(find.byKey(const Key('text-size')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('speed-0.75')));
    await tester.pumpAndSettle();
    await closeSheet(tester);
    await tester.tap(find.byKey(const Key('play')));
    await tester.pumpAndSettle();
    expect(speech.spoken.last, (text: 'Viele Kunden sind verärgert.', language: 'de', speed: 0.75));
  });

  testWidgets('"Start lesson" at the end opens the lesson', (tester) async {
    await openReader(tester);
    final list = find.descendant(of: find.byKey(const Key('reader-list')), matching: find.byType(Scrollable));
    await tester.scrollUntilVisible(find.byKey(const Key('start-lesson')), 300, scrollable: list);
    await tester.tap(find.byKey(const Key('start-lesson')));
    await tester.pumpAndSettle();
    expect(find.text('NEW WORD'), findsOneWidget);
  });

  testWidgets('an article that fails to load can be retried', (tester) async {
    reader = FakeReaderRepository()..failArticle = true;
    await tester.pumpWidget(app(
        profiles: FakeProfileRepository(stored: learner), feed: FakeFeedRepository(total: 1), reader: reader));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('article-1')));
    await tester.pumpAndSettle();
    expect(find.text('Article 1 not found'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(find.text('Bahn wird teurer'), findsOneWidget);
  });
}
