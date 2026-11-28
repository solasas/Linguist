import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../design/design.dart';

/// End of the story: the lesson (generated on first open), the summary and a chat with the tutor.
class StartLessonButton extends StatelessWidget {
  const StartLessonButton({super.key, required this.articleId, required this.onSummary});

  final int articleId;
  final VoidCallback onSummary;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Hairline(),
          const SizedBox(height: 16),
          const Label('End of the story'),
          const SizedBox(height: 14),
          KeyedSubtree(
            key: const Key('start-lesson'),
            child: PrimaryButton(label: '5 questions about this story', onPressed: () => context.push('/articles/$articleId/lesson')),
          ),
          const SizedBox(height: 10),
          Row(children: [
            Expanded(
              child: OutlinedButton(key: const Key('summary'), onPressed: onSummary, child: const Text('Summary')),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton(
                key: const Key('discuss-article'),
                onPressed: () => context.push('/chat?article=$articleId'),
                child: const Text('Talk about it'),
              ),
            ),
          ]),
        ],
      ),
    );
  }
}
