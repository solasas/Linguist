import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/features/onboarding/onboarding_controller.dart';

import '../../app_harness.dart';
import '../../fakes.dart';

void main() {
  final next = find.byKey(const Key('onboarding-next'));

  bool enabled(WidgetTester tester) => tester.widget<FilledButton>(next).onPressed != null;

  Future<void> tap(WidgetTester tester, String key) async {
    final target = find.byKey(Key(key));
    await Scrollable.ensureVisible(tester.element(target), alignment: 0.5);
    await tester.pumpAndSettle();
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  String? draftLevel(WidgetTester tester) => ProviderScope.containerOf(tester.element(next))
      .read(onboardingControllerProvider)
      .cefrLevel;

  testWidgets('signed-out users see email and Google sign-in', (tester) async {
    final auth = FakeAuthRepository(signedIn: false);
    await tester.pumpWidget(app(auth: auth));
    await tester.pumpAndSettle();

    expect(find.text('Sign in'), findsOneWidget);
    await tap(tester, 'google-sign-in');
    expect(auth.googleSignIns, 1);
  });

  testWidgets('learner with a complete profile goes straight to the feed', (tester) async {
    await tester.pumpWidget(app(profiles: FakeProfileRepository(stored: learner), feed: FakeFeedRepository(total: 2)));
    await tester.pumpAndSettle();

    expect(find.text('Your German feed'), findsOneWidget);
    expect(find.text('Article 1'), findsOneWidget);
    expect(find.text('Step 1 of 4'), findsNothing);
  });

  testWidgets('new learner completes the four onboarding screens and lands on home', (tester) async {
    final profiles = FakeProfileRepository();
    final feed = FakeFeedRepository(total: 1);
    await tester.pumpWidget(app(profiles: profiles, feed: feed));
    await tester.pumpAndSettle();

    // 1. Explanation language
    expect(find.text('Step 1 of 4'), findsOneWidget);
    expect(find.text('Telugu'), findsOneWidget);
    expect(enabled(tester), isFalse);
    await tap(tester, 'language-te');
    await tap(tester, 'onboarding-next');

    // 2. Target language and level; "Not sure" means A1
    expect(find.text('Step 2 of 4'), findsOneWidget);
    await tap(tester, 'language-de');
    expect(find.text('How well do you know German?'), findsOneWidget);
    expect(find.text('Elementary — I can handle simple everyday texts'), findsOneWidget);
    expect(enabled(tester), isFalse);
    await tap(tester, 'level-B2');
    expect(draftLevel(tester), 'B2');
    expect(enabled(tester), isTrue);
    await tap(tester, 'level-not-sure');
    expect(draftLevel(tester), 'A1');
    await tap(tester, 'onboarding-next');

    // 3. Interests: at least three
    expect(find.text('Step 3 of 4'), findsOneWidget);
    await tap(tester, 'interest-technology');
    await tap(tester, 'interest-sports');
    expect(enabled(tester), isFalse);
    await tap(tester, 'interest-travel');
    expect(enabled(tester), isTrue);
    await tap(tester, 'onboarding-next');

    // 4. Daily goal
    expect(find.text('Step 4 of 4'), findsOneWidget);
    for (final minutes in [5, 10, 15, 20]) {
      expect(find.byKey(Key('goal-$minutes')), findsOneWidget);
    }
    await tap(tester, 'goal-20');
    await tap(tester, 'onboarding-next');

    final saved = profiles.lastSaved!;
    expect(saved.explanationLanguage, 'te');
    expect(saved.targetLanguage, 'de');
    expect(saved.cefrLevel, 'A1');
    expect(saved.interests, ['technology', 'sports', 'travel']);
    expect(saved.dailyGoalMinutes, 20);

    expect(find.text('Your German feed'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(feed.requests, ['de:0']);
  });

  testWidgets('bottom navigation switches between the four tabs', (tester) async {
    final auth = FakeAuthRepository();
    await tester.pumpWidget(app(auth: auth, profiles: FakeProfileRepository(stored: learner)));
    await tester.pumpAndSettle();

    await tester.tap(find.descendant(of: find.byType(NavigationBar), matching: find.text('Vocabulary')));
    await tester.pumpAndSettle();
    expect(find.textContaining('No saved words yet.'), findsOneWidget);
    await tester.tap(find.descendant(of: find.byType(NavigationBar), matching: find.text('Progress')));
    await tester.pumpAndSettle();
    expect(find.text('4-day streak'), findsOneWidget);
    await tester.tap(find.descendant(of: find.byType(NavigationBar), matching: find.text('Profile')));
    await tester.pumpAndSettle();
    expect(find.text('Learning German at B1 (self-reported)'), findsOneWidget);

    await tester.tap(find.byKey(const Key('sign-out')));
    await tester.pumpAndSettle();
    expect(find.text('Sign in'), findsOneWidget);
  });

  test('interests are capped at the maximum', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = container.read(onboardingControllerProvider.notifier);
    for (var i = 0; i < maxInterests + 3; i++) {
      controller.toggleInterest('topic $i');
    }
    expect(container.read(onboardingControllerProvider).interests, hasLength(maxInterests));
    controller.toggleInterest('topic 0');
    expect(container.read(onboardingControllerProvider).interests, isNot(contains('topic 0')));
  });

  test('choosing a level after "Not sure" clears it', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = container.read(onboardingControllerProvider.notifier);
    controller.setLevelNotSure();
    expect(container.read(onboardingControllerProvider).cefrLevel, 'A1');
    controller.setLevel('B1');
    final draft = container.read(onboardingControllerProvider);
    expect(draft.cefrLevel, 'B1');
    expect(draft.levelNotSure, isFalse);
  });
}
