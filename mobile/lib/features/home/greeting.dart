import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The time now; tests replace it.
final clockProvider = Provider<DateTime Function()>((ref) => DateTime.now);

/// Whether Today greets the learner: when the app starts and when it is reopened after [awayFor] in the background,
/// until they refresh or leave the screen.
class GreetingController extends Notifier<bool> {
  static const awayFor = Duration(hours: 4);

  DateTime? _hiddenAt;

  @override
  bool build() {
    final now = ref.watch(clockProvider);
    final lifecycle = AppLifecycleListener(
      onHide: () => _hiddenAt = now(),
      onShow: () {
        final hiddenAt = _hiddenAt;
        if (hiddenAt != null && now().difference(hiddenAt) >= awayFor) state = true;
      },
    );
    ref.onDispose(lifecycle.dispose);
    return true;
  }

  void dismiss() => state = false;
}

final greetingProvider = NotifierProvider<GreetingController, bool>(GreetingController.new);
