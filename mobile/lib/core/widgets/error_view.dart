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
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Kicker(offline ? 'Offline' : 'Stop the presses', color: Palette.vermilionText),
            const SizedBox(height: 10),
            Icon(offline ? Icons.wifi_off : Icons.error_outline, size: 36, color: Palette.ink),
            const SizedBox(height: 12),
            Text(friendlyMessage(error, fallback: fallback),
                key: const Key('error-message'), textAlign: TextAlign.center, style: Typo.body.copyWith(fontSize: 16)),
            const SizedBox(height: 18),
            OutlinedButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ),
      ),
    );
  }
}
