import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// End of the article: the lesson (generated on first open) and a chat with the tutor about the article.
class StartLessonButton extends StatelessWidget {
  const StartLessonButton({super.key, required this.articleId});

  final int articleId;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FilledButton.icon(
            key: const Key('start-lesson'),
            onPressed: () => context.push('/articles/$articleId/lesson'),
            icon: const Icon(Icons.school_outlined),
            label: const Text('Start lesson'),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            key: const Key('discuss-article'),
            onPressed: () => context.push('/chat?article=$articleId'),
            icon: const Icon(Icons.forum_outlined),
            label: const Text('Discuss this article'),
          ),
        ],
      ),
    );
  }
}
