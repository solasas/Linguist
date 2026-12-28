import 'package:flutter/material.dart';

import '../../design/design.dart';
import '../errors.dart';

/// A friendly message with a retry button (see [friendlyMessage]); says "offline" when there is no connection.
class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.error, required this.onRetry, this.fallback = 'Something went wrong.'});

  final Object? error;
  final VoidCallback onRetry;
  final String fallback;

  @override
  Widget build(BuildContext context) {
    final offline = isOfflineError(error);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Space.screen),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Icon(offline ? Icons.wifi_off : Icons.error_outline, size: 28, color: Signal.textMuted),
            const SizedBox(height: 14),
            Label(offline ? 'Offline' : 'Something went wrong', textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text(friendlyMessage(error, fallback: fallback),
                key: const Key('error-message'), textAlign: TextAlign.center, style: Typo.bodyText),
            const SizedBox(height: 20),
            OutlinedButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ),
      ),
    );
  }
}
