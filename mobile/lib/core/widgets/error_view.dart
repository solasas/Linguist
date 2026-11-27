import 'package:flutter/material.dart';

import '../errors.dart';

/// A friendly message with a retry button (see [friendlyMessage]); an offline icon when there is no connection.
class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.error, required this.onRetry, this.fallback = 'Something went wrong.'});

  final Object? error;
  final VoidCallback onRetry;
  final String fallback;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(isOfflineError(error) ? Icons.wifi_off : Icons.error_outline, size: 48,
                color: Theme.of(context).colorScheme.error),
            const SizedBox(height: 12),
            Text(friendlyMessage(error, fallback: fallback), key: const Key('error-message'), textAlign: TextAlign.center),
            const SizedBox(height: 12),
            OutlinedButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ),
      ),
    );
  }
}
