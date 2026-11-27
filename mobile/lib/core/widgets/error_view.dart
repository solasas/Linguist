import 'package:flutter/material.dart';

import '../api_client.dart';

/// A message with a retry button. Shows the backend's ProblemDetail text for [ApiException]s.
class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.error, required this.onRetry, this.fallback = 'Something went wrong.'});

  final Object? error;
  final VoidCallback onRetry;
  final String fallback;

  @override
  Widget build(BuildContext context) {
    final error = this.error;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cloud_off, size: 48, color: Theme.of(context).colorScheme.error),
            const SizedBox(height: 12),
            Text(error is ApiException ? error.message : fallback, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            OutlinedButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ),
      ),
    );
  }
}
