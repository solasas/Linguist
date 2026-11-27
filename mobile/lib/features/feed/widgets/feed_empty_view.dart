import 'package:flutter/material.dart';

import '../../../design/design.dart';

/// Shown when there are no unread articles.
class FeedEmptyView extends StatelessWidget {
  const FeedEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Column(children: [
        Text.rich(
          const TextSpan(children: [
            TextSpan(text: 'The presses are '),
            TextSpan(text: 'quiet.', style: TextStyle(fontStyle: FontStyle.italic)),
          ]),
          textAlign: TextAlign.center,
          style: Typo.headlineM,
        ),
        const SizedBox(height: 10),
        Text('No new articles right now.\nPull down to check again.', textAlign: TextAlign.center, style: Typo.body),
      ]),
    );
  }
}
