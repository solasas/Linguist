import 'package:flutter/material.dart';

/// Shown when there are no unread articles. Scrollable so pull to refresh still works.
class FeedEmptyView extends StatelessWidget {
  const FeedEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(32),
      children: [
        const SizedBox(height: 80),
        Icon(Icons.newspaper, size: 48, color: Theme.of(context).colorScheme.outline),
        const SizedBox(height: 12),
        const Text('No new articles right now.\nPull down to check again.', textAlign: TextAlign.center),
      ],
    );
  }
}
