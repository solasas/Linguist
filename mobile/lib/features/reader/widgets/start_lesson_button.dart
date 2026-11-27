import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../design/design.dart';

/// End of the article: the lesson (generated on first open) and a chat with the tutor about the article.
class StartLessonButton extends StatelessWidget {
  const StartLessonButton({super.key, required this.articleId});

  final int articleId;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(height: 1.5, color: Palette.ruleStrong),
          const SizedBox(height: 10),
          const Kicker('End of story', color: Palette.inkMuted),
          const SizedBox(height: 18),
          FilledButton(
            key: const Key('start-lesson'),
            onPressed: () => context.push('/articles/$articleId/lesson'),
            child: const Row(mainAxisSize: MainAxisSize.min, children: [
              Text('Start lesson'),
              SizedBox(width: 12),
              Icon(Icons.arrow_forward, size: 20),
            ]),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            key: const Key('discuss-article'),
            onPressed: () => context.push('/chat?article=$articleId'),
            child: const Text('Discuss with the tutor'),
          ),
        ],
      ),
    );
  }
}
