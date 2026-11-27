import 'dart:async';

import 'package:flutter/foundation.dart';

/// Tells GoRouter to re-run its redirect when sign-in state or the profile changes.
class RouterRefresh extends ChangeNotifier {
  RouterRefresh(Stream<bool> signedInChanges, {required void Function() onAuthChange}) {
    _sub = signedInChanges.listen((_) {
      onAuthChange();
      notifyListeners();
    });
  }

  late final StreamSubscription<bool> _sub;

  void refresh() => notifyListeners();

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }
}
