import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../app_harness.dart';
import '../fakes.dart';
import '../progress_fakes.dart';

void main() {
  late FakeSessionsRepository sessions;

  Future<void> start(WidgetTester tester) async {
    sessions = FakeSessionsRepository();
    await tester.pumpWidget(app(
        profiles: FakeProfileRepository(stored: learner), feed: FakeFeedRepository(total: 1), sessions: sessions));
    await tester.pumpAndSettle();
  }

  Future<void> back(WidgetTester tester) async {
    // the screens use their own back / close buttons
    await tester.tap(find.byWidgetPredicate(
        (w) => w is Tooltip && const {'Back', 'Close lesson', 'Close review'}.contains(w.message)).last);
    await tester.pumpAndSettle();
  }

  testWidgets('reading, lessons, chat and reviews each record a session while open', (tester) async {
    await start(tester);
    expect(sessions.events, isEmpty); // the feed is not a learning session

    await tester.tap(find.byKey(const Key('article-1')));
    await tester.pumpAndSettle();
    expect(sessions.events, ['start reading 1']);

    final list = find.descendant(of: find.byKey(const Key('reader-list')), matching: find.byType(Scrollable));
    await tester.scrollUntilVisible(find.byKey(const Key('start-lesson')), 300, scrollable: list);
    await tester.tap(find.byKey(const Key('start-lesson')));
    await tester.pumpAndSettle();
    expect(sessions.events.last, 'start lesson 2');
    await back(tester);
    expect(sessions.events.last, 'end 2');

    await tester.tap(find.byKey(const Key('discuss-article-action')));
    await tester.pumpAndSettle();
    expect(sessions.events.last, 'start chat 3');
    await back(tester);
    await back(tester);
    expect(sessions.events, ['start reading 1', 'start lesson 2', 'end 2', 'start chat 3', 'end 3', 'end 1']);
  });

  testWidgets('the app going to the background ends the session; coming back starts a new one', (tester) async {
    await start(tester);
    await tester.ensureVisible(find.byKey(const Key('open-tutor')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('open-tutor')));
    await tester.pumpAndSettle();
    expect(sessions.events, ['start chat 1']);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    await tester.pumpAndSettle();
    expect(sessions.events.last, 'end 1');

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(sessions.events.last, 'start chat 2');
  });
}
