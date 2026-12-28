import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/design/design.dart';

import '../../app_harness.dart';
import '../../fakes.dart';
import '../../lesson_fakes.dart';
import '../../vocabulary_fakes.dart';

void main() {
  late FakeLessonRepository lessons;

  /// Feed → article → "Start lesson", like a learner.
  Future<void> openLesson(WidgetTester tester, {FakeLessonRepository? repo}) async {
    lessons = repo ?? FakeLessonRepository();
    await tester.pumpWidget(app(
      profiles: FakeProfileRepository(stored: learner),
      feed: FakeFeedRepository(total: 1),
      lessons: lessons,
      vocabulary: FakeVocabularyRepository(),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('article-1')));
    await tester.pumpAndSettle();
    final list = find.descendant(of: find.byKey(const Key('reader-list')), matching: find.byType(Scrollable));
    await tester.scrollUntilVisible(find.byKey(const Key('start-lesson')), 300, scrollable: list);
    await tester.tap(find.byKey(const Key('start-lesson')));
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, String key) async {
    await tester.tap(find.byKey(Key(key)));
    await tester.pumpAndSettle();
  }

  bool nextEnabled(WidgetTester tester) =>
      tester.widget<FilledButton>(find.byKey(const Key('lesson-next'))).onPressed != null;

  SegmentBar progress(WidgetTester tester) =>
      tester.widget<SegmentBar>(find.descendant(of: find.byKey(const Key('lesson-progress')), matching: find.byType(SegmentBar)));

  testWidgets('steps go vocabulary, grammar, questions, blanks with a progress bar', (tester) async {
    await openLesson(tester);
    expect(lessons.calls, ['start 1']);
    expect(find.text('1/6'), findsOneWidget);
    expect(progress(tester).total, 6);
    expect(progress(tester).done, 1);
    expect(find.text('erhöhen'), findsOneWidget);
    expect(find.text('to raise'), findsOneWidget);

    await tap(tester, 'lesson-next');
    expect(find.text('Kunde'), findsOneWidget);
    await tap(tester, 'lesson-next');
    expect(find.text('Verb second'), findsOneWidget);
    await tap(tester, 'lesson-next');
    expect(find.text('Was erhöht die Bahn?'), findsOneWidget);
    expect(nextEnabled(tester), isFalse); // a question needs an answer

    await tap(tester, 'lesson-back');
    expect(find.text('Verb second'), findsOneWidget);
  });

  testWidgets('vocabulary cards can be saved; failures are explained', (tester) async {
    await openLesson(tester);
    await tap(tester, 'lesson-save-word');
    expect(find.text('Saved'), findsOneWidget);
    expect(lessons.calls, contains('save 0'));

    await tap(tester, 'lesson-next');
    lessons.saveStatus = 422;
    await tap(tester, 'lesson-save-word');
    expect(find.text('Cannot save this word'), findsOneWidget);
    lessons.saveStatus = 409; // already saved counts as saved
    await tap(tester, 'lesson-save-word');
    expect(find.text('Saved'), findsOneWidget);
  });

  testWidgets('multiple choice shows correct or incorrect right away with the explanation', (tester) async {
    await openLesson(tester);
    for (var i = 0; i < 3; i++) {
      await tap(tester, 'lesson-next');
    }
    await tap(tester, 'option-0');
    expect(find.text('Right.'), findsOneWidget);
    expect(find.text('Because of sentence 1.'), findsOneWidget);
    await tap(tester, 'option-2'); // locked after the first answer
    expect(lessons.calls.where((c) => c.startsWith('check')), ['check 0 0']);

    await tap(tester, 'lesson-next');
    lessons.failNextCheck = true;
    await tap(tester, 'option-3');
    expect(find.text('Server error'), findsOneWidget);
    await tap(tester, 'option-3');
    expect(find.text("Close. Here's the clue."), findsOneWidget);
    expect(find.text('Because of sentence 2.'), findsOneWidget);
  });

  testWidgets('finishing submits all answers and shows the score and what was missed', (tester) async {
    await openLesson(tester);
    for (var i = 0; i < 3; i++) {
      await tap(tester, 'lesson-next');
    }
    await tap(tester, 'option-0'); // right
    await tap(tester, 'lesson-next');
    await tap(tester, 'option-3'); // wrong
    await tap(tester, 'lesson-next');
    expect(find.text('Viele ___ sind verärgert.'), findsOneWidget);
    expect(find.text('Hint: people who buy tickets'), findsOneWidget);
    await tester.enterText(find.byKey(const Key('blank-input')), '  KUNDEN ');
    await tester.pumpAndSettle();
    expect(find.text('Finish'), findsOneWidget);
    await tap(tester, 'lesson-next');

    expect(lessons.submittedQuestions, [0, 3]);
    expect(lessons.submittedBlanks, ['KUNDEN']); // trimmed; case is ignored when grading
    expect(find.text('67%'), findsOneWidget);
    expect(find.text('2 of 3 correct'), findsOneWidget);
    expect(find.byKey(const Key('missed-question-1')), findsOneWidget);
    expect(find.textContaining('Your answer: Niemand'), findsOneWidget);
    expect(find.textContaining('Correct: Die Kunden'), findsOneWidget);
    expect(find.byKey(const Key('missed-blank-0')), findsNothing);

    await tap(tester, 'review-words');
    expect(find.text('Practise · 1 of 2'), findsOneWidget);
  });

  testWidgets('"Back to feed" returns home', (tester) async {
    await openLesson(tester);
    for (var i = 0; i < 3; i++) {
      await tap(tester, 'lesson-next');
    }
    await tap(tester, 'option-0');
    await tap(tester, 'lesson-next');
    await tap(tester, 'option-1');
    await tap(tester, 'lesson-next');
    await tap(tester, 'lesson-next'); // blank left empty
    expect(find.byKey(const Key('missed-blank-0')), findsOneWidget);
    expect(find.textContaining('Your answer: —'), findsOneWidget);

    await tap(tester, 'back-to-feed');
    expect(find.byKey(const Key('home-streak')), findsOneWidget);
  });

  testWidgets('a lesson that fails to generate can be retried', (tester) async {
    await openLesson(tester, repo: FakeLessonRepository()..failStart = true);
    expect(find.text('The AI service returned an invalid result.'), findsOneWidget);
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(find.text('New word'), findsOneWidget);
  });
}
