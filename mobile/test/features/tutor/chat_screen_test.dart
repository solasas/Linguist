import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/features/tutor/correction_diff.dart';

import '../../app_harness.dart';
import '../../fakes.dart';
import '../../reader_fakes.dart';
import '../../tutor_fakes.dart';

void main() {
  late FakeTutorRepository tutor;
  late FakeSpeech speech;

  Future<void> pumpApp(WidgetTester tester, {FakeTutorRepository? repo}) async {
    tutor = repo ?? FakeTutorRepository();
    speech = FakeSpeech();
    await tester.pumpWidget(app(
      profiles: FakeProfileRepository(stored: learner),
      feed: FakeFeedRepository(total: 1),
      tutor: tutor,
      speech: speech,
    ));
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, String key) async {
    await tester.tap(find.byKey(Key(key)));
    await tester.pumpAndSettle();
  }

  Future<void> say(WidgetTester tester, String text) async {
    await tester.enterText(find.byKey(const Key('chat-input')), text);
    await tap(tester, 'chat-send');
  }

  testWidgets('"Discuss this article" opens the chat with the tutor\'s question', (tester) async {
    await pumpApp(tester);
    await tap(tester, 'article-1');
    await tap(tester, 'discuss-article');

    expect(tutor.starts, [1]);
    expect(find.text('Lena'), findsOneWidget);
    expect(find.text('ABOUT: BAHN WIRD TEURER'), findsOneWidget);
    expect(find.text('Hallo! Wir sprechen über die Bahn.'), findsOneWidget);
    expect(find.text("Hi! We're talking about the railway. Do you often take the train?"), findsOneWidget);

    // EN hides the translations; "Say it simpler" adds an easier version; "Help me answer" offers an answer
    await tap(tester, 'toggle-translations');
    expect(find.text("Hi! We're talking about the railway. Do you often take the train?"), findsNothing);
    await tap(tester, 'say-simpler');
    expect(find.byKey(const Key('simpler-1')), findsOneWidget);
    await tap(tester, 'help-answer');
    expect(find.text('Ja, jeden Tag.'), findsOneWidget);
    await tap(tester, 'use-hint');
    expect(find.widgetWithText(TextField, 'Ja, jeden Tag.'), findsOneWidget);
    expect(find.text('Fährst du oft Zug?'), findsOneWidget);
  });

  testWidgets('learner messages show corrections with the corrected words highlighted', (tester) async {
    await pumpApp(tester);
    await tap(tester, 'article-1');
    await tap(tester, 'discuss-article');
    await say(tester, 'Ich habe gefahren mit dem Zug.');

    expect(tutor.sent, ['Ich habe gefahren mit dem Zug.']);
    expect(find.text('Ich habe gefahren mit dem Zug.'), findsOneWidget);
    expect(find.text('fahren uses sein.'), findsOneWidget);
    final rich = tester.widget<Text>(find.byKey(const Key('correction-text')));
    final spans = (rich.textSpan! as TextSpan).children!.cast<TextSpan>();
    expect(find.text('ONE SMALL FIX'), findsOneWidget);
    final struck = spans.firstWhere((s) => s.style?.decoration == TextDecoration.lineThrough);
    expect(struck.text, 'habe gefahren');
    expect(spans.where((s) => s.style?.fontWeight == FontWeight.bold).map((s) => s.text), ['bin']);
    expect(find.text('Toll!'), findsOneWidget);

    await say(tester, 'Nach Berlin.');
    expect(find.byKey(const Key('corrections-103')), findsNothing); // no corrections, no box
  });

  testWidgets('tutor messages have a play button that reads them in the article language', (tester) async {
    await pumpApp(tester);
    await tap(tester, 'article-1');
    await tap(tester, 'discuss-article');
    await tap(tester, 'play-1');
    expect(speech.spoken.single,
        (text: 'Hallo! Wir sprechen über die Bahn. Fährst du oft Zug?', language: 'de', speed: 1.0));
  });

  testWidgets('The Tutor tab opens a free conversation where the learner speaks first', (tester) async {
    await pumpApp(tester);
    await tap(tester, 'nav-tutor');
    expect(tutor.starts, [null]);
    expect(find.text('Free conversation'), findsOneWidget);
    expect(find.text('Say hello in German to start.'), findsOneWidget);
    await say(tester, 'Hallo!');
    expect(find.text('Wohin?'), findsOneWidget);
  });

  testWidgets('a failed message can be retried; a failed start shows Retry', (tester) async {
    await pumpApp(tester, repo: FakeTutorRepository()..failNextSend = true..failStart = true);
    await tap(tester, 'nav-tutor');
    expect(find.text('The AI service returned an invalid result.'), findsOneWidget);
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    await say(tester, 'Hallo!');
    expect(find.text('The tutor could not answer.'), findsOneWidget);
    await tap(tester, 'chat-retry');
    expect(tutor.sent, ['Hallo!', 'Hallo!']);
    expect(find.text('Wohin?'), findsOneWidget);
  });

  test('only words that are new in the correction are highlighted', () {
    List<String> changed(String a, String b) =>
        correctedWords(a, b).where((w) => w.changed).map((w) => w.text).toList();
    expect(changed('habe gefahren', 'bin gefahren'), ['bin']);
    expect(changed('der Film', 'den Film'), ['den']);
    expect(changed('ich gehe in Kino', 'ich gehe ins Kino'), ['ins']);
    expect(changed('Das ist gut', 'das ist gut'), isEmpty); // case only
    expect(changed('sehr', 'sehr sehr'), ['sehr']); // the extra repeat is new
    expect(correctedWords('a', 'b, c').map((w) => w.text).join(), 'b, c');
  });
}
