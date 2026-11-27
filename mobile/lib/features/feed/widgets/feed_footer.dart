import 'package:flutter/material.dart';

import '../../../design/design.dart';

/// Bottom of the list while paging: a spinner, or a retry button after a failed page.
class FeedFooter extends StatelessWidget {
  const FeedFooter({super.key, required this.failed, required this.onRetry});

  final bool failed;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: failed
            ? OutlinedButton.icon(onPressed: onRetry, icon: const Icon(Icons.refresh), label: const Text('Load more'))
            : const CircularProgressIndicator(color: Palette.ink, strokeWidth: 2),
      ),
    );
  }
}
