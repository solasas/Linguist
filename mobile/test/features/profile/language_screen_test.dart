import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../app_harness.dart';
import '../../fakes.dart';
import '../../progress_fakes.dart';
import '../../tutor_fakes.dart';
import '../../vocabulary_fakes.dart';

void main() {
  Future<void> tap(WidgetTester tester, String key) async {
    await tester.ensureVisible(find.byKey(Key(key)));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(Key(key)));
    await tester.pumpAndSettle();
  }

  bool canSave(WidgetTester tester) =>
      tester
          .widget<FilledButton>(find.descendant(of: find.byKey(const Key('language-save')), matching: find.byType(FilledButton)))
          .onPressed !=
      null;

  testWidgets('switching to Hindi moves Today, Words, the tutor and Progress to Hindi', (tester) async {
    final profiles = FakeProfileRepository(stored: learner);
    final feed = FakeFeedRepository(total: 1);
    final vocabulary = FakeVocabularyRepository();
    final tutor = FakeTutorRepository();
    final progress = FakeProgressRepository();
    await tester.pumpWidget(
        app(profiles: profiles, feed: feed, vocabulary: vocabulary, tutor: tutor, progress: progress));
    await tester.pumpAndSettle();
    await tap(tester, 'nav-tutor');
    await tap(tester, 'nav-vocabulary');
    expect(vocabulary.lastLanguage, 'de');
    expect(tutor.starts, hasLength(1));
    await tap(tester, 'nav-home');

    await tap(tester, 'open-profile');
    await tap(tester, 'change-language');
    expect(canSave(tester), isFalse); // nothing changed yet
    await tap(tester, 'language-hi');
    expect(find.text('Choose your level'), findsOneWidget);
    expect(canSave(tester), isFalse);
    await tap(tester, 'level-A1');
    expect(find.text('Read Hindi'), findsOneWidget);
    await tap(tester, 'language-save');

    expect(find.byKey(const Key('greeting')), findsOneWidget);
    expect(feed.requests, ['de:0', 'hi:0']);
    expect(progress.loads.last.$1, 'hi');
    await tap(tester, 'nav-vocabulary');
    expect(vocabulary.lastLanguage, 'hi');
    await tap(tester, 'nav-tutor');
    expect(tutor.starts, hasLength(2));

    // back to German: the old level is remembered
    await tap(tester, 'nav-home');
    await tap(tester, 'open-profile');
    expect(find.text('Learning Hindi at A1 (self-reported)'), findsOneWidget);
    await tap(tester, 'change-language');
    await tap(tester, 'language-de');
    await tap(tester, 'language-save');
    expect((profiles.stored!.targetLanguage, profiles.stored!.cefrLevel), ('de', 'B1'));
  });

  testWidgets('a failed switch says so and changes nothing', (tester) async {
    final profiles = FakeProfileRepository(stored: learner)..switchError = StateError('raw detail');
    await tester.pumpWidget(app(profiles: profiles));
    await tester.pumpAndSettle();
    await tap(tester, 'open-profile');
    await tap(tester, 'change-language');
    await tap(tester, 'level-B2');
    await tap(tester, 'language-save');
    expect(find.text("The language couldn't be changed. Please try again."), findsOneWidget);
    expect(profiles.stored, learner);
  });
}
