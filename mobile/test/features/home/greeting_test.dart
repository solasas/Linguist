import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/features/home/greeting.dart';

void main() {
  testWidgets('greets again only after a long time in the background', (tester) async {
    var now = DateTime(2026, 1, 5, 9);
    final container = ProviderContainer(overrides: [clockProvider.overrideWithValue(() => now)]);
    addTearDown(container.dispose);

    void away(Duration time) {
      for (final s in [AppLifecycleState.inactive, AppLifecycleState.hidden, AppLifecycleState.paused]) {
        tester.binding.handleAppLifecycleStateChanged(s);
      }
      now = now.add(time);
      for (final s in [AppLifecycleState.hidden, AppLifecycleState.inactive, AppLifecycleState.resumed]) {
        tester.binding.handleAppLifecycleStateChanged(s);
      }
    }

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    expect(container.read(greetingProvider), isTrue);
    container.read(greetingProvider.notifier).dismiss();
    away(const Duration(minutes: 20));
    expect(container.read(greetingProvider), isFalse);
    away(const Duration(hours: 5));
    expect(container.read(greetingProvider), isTrue);
  });
}
