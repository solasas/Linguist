import 'package:flutter/material.dart';

import '../../../design/design.dart';

/// Shown when there are no unread stories.
class FeedEmptyView extends StatelessWidget {
  const FeedEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 36),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text("You've read everything.", style: Typo.sectionTitle),
        const SizedBox(height: 8),
        Text('No new articles right now.\nPull down to check again.', style: Typo.body(15, color: Signal.textMuted)),
      ]),
    );
  }
}
