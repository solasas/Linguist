import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../design/design.dart';
import '../reader_providers.dart';
import 'story_ladder.dart';

/// End of the story: the lesson (generated on first open), the summary, a chat with the tutor, and the same story
/// from other sources.
class StartLessonButton extends ConsumerWidget {
  const StartLessonButton({super.key, required this.articleId, required this.onSummary, required this.onOpenVersion});

  final int articleId;
  final VoidCallback onSummary;
  final ValueChanged<int> onOpenVersion;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasVersions = (ref.watch(versionsProvider(articleId)).value?.length ?? 0) > 1;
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
          if (hasVersions) ...[
            const SizedBox(height: 32),
            const Label('Same story, other sources'),
            const SizedBox(height: 8),
            StoryLadder(articleId: articleId, onOpen: onOpenVersion),
          ],
        ],
      ),
    );
  }
}
