import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../app_harness.dart';
import '../../fakes.dart';

void main() {
  Future<FakeProfileRepository> openProfile(WidgetTester tester) async {
    final profiles = FakeProfileRepository(stored: learner);
    await tester.pumpWidget(app(profiles: profiles, feed: FakeFeedRepository(total: 1)));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('open-profile')));
    await tester.pumpAndSettle();
    return profiles;
  }

  Future<void> toggle(WidgetTester tester) async {
    await tester.ensureVisible(find.byKey(const Key('tap-sharing')));
    await tester.tap(find.byKey(const Key('tap-sharing')));
    await tester.pumpAndSettle();
  }

  Finder check() => find.descendant(of: find.byKey(const Key('tap-sharing')), matching: find.byIcon(Icons.check));

  testWidgets('sharing is off until the learner turns it on, and can be turned off', (tester) async {
    final profiles = await openProfile(tester);
    expect(check(), findsNothing);
    expect(tester.getSemantics(find.byKey(const Key('tap-sharing'))),
        isSemantics(hasEnabledState: true, isEnabled: true, hasToggledState: true, isToggled: false));
    await toggle(tester);
    expect(check(), findsOneWidget);
    expect(profiles.stored!.shareTaps, isTrue);
    await toggle(tester);
    expect(check(), findsNothing);
    expect(profiles.stored!.shareTaps, isFalse);
  });

  testWidgets('a failure keeps the old choice and says so', (tester) async {
    final profiles = await openProfile(tester);
    profiles.sharingError = Exception('offline');
    await toggle(tester);
    expect(check(), findsNothing);
    expect(find.text("That couldn't be changed. Please try again."), findsOneWidget);
  });
}
