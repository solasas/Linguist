import 'package:flutter/material.dart';

import '../errors.dart';

/// Shows a short, friendly error at the bottom of the screen (keeps whatever is on screen).
void showErrorSnack(BuildContext context, Object error, {required String fallback}) {
  final messenger = ScaffoldMessenger.maybeOf(context);
  messenger?.hideCurrentSnackBar();
  messenger?.showSnackBar(SnackBar(content: Text(friendlyMessage(error, fallback: fallback))));
}

/// Runs a pull-to-refresh. On failure the loaded content stays and a snack bar explains why.
Future<void> refreshKeepingContent(BuildContext context, Future<Object?> Function() refresh,
    {String fallback = "Couldn't refresh. Please try again."}) async {
  try {
    await refresh();
  } catch (e) {
    if (context.mounted) showErrorSnack(context, e, fallback: fallback);
  }
}
