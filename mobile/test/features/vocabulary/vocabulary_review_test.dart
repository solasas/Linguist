import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/design/tokens.dart';
import 'package:linguist/features/review/widgets/highlighted_sentence.dart';
import 'package:linguist/features/reader/tokenizer.dart';

import '../../app_harness.dart';
import '../../fakes.dart';
import '../../vocabulary_fakes.dart';

void main() {
  late FakeVocabularyRepository vocabulary;

  Future<void> openVocabulary(WidgetTester tester, {FakeVocabularyRepository? repo}) async {
    vocabulary = repo ?? FakeVocabularyRepository();
    await tester.pumpWidget(app(profiles: FakeProfileRepository(stored: learner), vocabulary: vocabulary));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('nav-vocabulary')));
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, String key) async {
    await tester.tap(find.byKey(Key(key)));
    await tester.pumpAndSettle();
  }

  group('Vocabulary tab', () {
    testWidgets('shows the due count and every saved word', (tester) async {
      await openVocabulary(tester);
      expect(find.text('2 due today', findRichText: true), findsOneWidget);
      expect(find.text('Preis'), findsOneWidget);
      expect(find.text('price · seen as “Preise”'), findsOneWidget);
      expect(find.text('Ticket'), findsOneWidget);
      expect(find.text('DUE'), findsNWidgets(2));
    });

    testWidgets('search filters by word, form or meaning', (tester) async {
      await openVocabulary(tester);
      await tester.enterText(find.byKey(const Key('vocabulary-search')), 'custom');
      await tester.pumpAndSettle();
      expect(find.text('Kunde'), findsOneWidget);
      expect(find.text('Preis'), findsNothing);

      await tester.enterText(find.byKey(const Key('vocabulary-search')), 'preise');
      await tester.pumpAndSettle();
      expect(find.text('Preis'), findsOneWidget);

      await tester.enterText(find.byKey(const Key('vocabulary-search')), 'xyz');
      await tester.pumpAndSettle();
      expect(find.text('No saved word matches.'), findsOneWidget);
    });

    testWidgets('nothing due disables review; no words shows how to save one', (tester) async {
      await openVocabulary(tester, repo: FakeVocabularyRepository(words: [savedWord(3, 'Ticket', due: false)]));
      expect(find.text('Nothing due. Well done.', findRichText: true), findsOneWidget);
      expect(find.byKey(const Key('review-now')), findsNothing);
    });

    testWidgets('a failed load can be retried', (tester) async {
      final repo = FakeVocabularyRepository(words: [])..failList = true;
      await openVocabulary(tester, repo: repo);
      expect(find.text('Backend is down'), findsOneWidget);
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();
      expect(find.textContaining('No saved words yet.'), findsOneWidget);
    });
  });

  group('Flashcard review', () {
    testWidgets('front shows the word and its sentence; tap flips to meaning and example', (tester) async {
      await openVocabulary(tester);
      await tap(tester, 'review-now');

      expect(find.text('CARD 01 / 02'), findsOneWidget);
      expect(find.byKey(const Key('card-word')), findsOneWidget);
      expect(find.text('Preis'), findsOneWidget);
      final sentence = tester.widget<Text>(find.byKey(const Key('card-sentence')));
      final spans = (sentence.textSpan! as TextSpan).children!.cast<TextSpan>();
      final marked = spans.where((s) => s.style?.backgroundColor == Palette.highlightA).map((s) => s.text).toList();
      expect(marked, ['Preise']);
      expect(find.byKey(const Key('grade-good')), findsNothing);

      await tap(tester, 'flashcard');
      expect(find.byKey(const Key('card-meaning')), findsOneWidget);
      expect(find.text('price'), findsOneWidget);
      expect(find.text('Beispiel mit Preis.'), findsOneWidget);
      expect(find.text('Example with price.'), findsOneWidget);
      for (final label in ['Again', 'Hard', 'Good', 'Easy']) {
        expect(find.text(label), findsOneWidget);
      }
    });

    testWidgets('buttons send grades 1/3/4/5 and the summary counts them', (tester) async {
      final words = [
        for (var i = 1; i <= 4; i++) savedWord(i, 'Wort$i', sentence: 'Ein Wort$i hier.', meaning: 'word $i'),
      ];
      await openVocabulary(tester, repo: FakeVocabularyRepository(words: words));
      await tap(tester, 'review-now');

      for (final grade in ['again', 'hard', 'good', 'easy']) {
        await tap(tester, 'show-answer');
        await tap(tester, 'grade-$grade');
      }
      expect(vocabulary.reviews, [(1, 1), (2, 3), (3, 4), (4, 5)]);

      expect(find.text('You reviewed 4 words.'), findsOneWidget);
      for (final grade in ['again', 'hard', 'good', 'easy']) {
        expect(find.descendant(of: find.byKey(Key('summary-$grade')), matching: find.text('1')), findsOneWidget);
      }

      final listsBefore = vocabulary.listCalls;
      await tap(tester, 'review-done');
      expect(find.byKey(const Key('vocabulary-search')), findsOneWidget); // back on the Words tab
      expect(vocabulary.listCalls, greaterThan(listsBefore)); // the list refreshes after a session
    });

    testWidgets('a failed review keeps the card so it can be graded again', (tester) async {
      await openVocabulary(tester);
      await tap(tester, 'review-now');
      vocabulary.failNextReview = true;
      await tap(tester, 'flashcard');
      await tap(tester, 'grade-good');

      expect(find.text('Could not save the review. Try again.'), findsOneWidget);
      expect(find.text('CARD 01 / 02'), findsOneWidget);
      await tap(tester, 'grade-good');
      expect(find.text('CARD 02 / 02'), findsOneWidget);
      expect(vocabulary.reviews, [(1, 4)]);
    });
  });

  test('highlighting matches the whole word in any case', () {
    bool hit(String token) => HighlightedSentence.isHighlighted(Token(token, isWord: true), 'Preise');
    expect(hit('Preise'), isTrue);
    expect(hit('preise'), isTrue);
    expect(hit('Preisen'), isFalse);
    expect(HighlightedSentence.isHighlighted(const Token('Preise', isWord: false), 'Preise'), isFalse);
  });
}
