import 'package:flutter/material.dart';

import '../widgets/story_ladder.dart';
import 'reader_sheet.dart';

/// The same story from other sources, opened from the top of an article.
class VersionsSheet extends StatelessWidget {
  const VersionsSheet({super.key, required this.articleId, required this.onOpen});

  final int articleId;
  final ValueChanged<int> onOpen;

  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const SheetHeader('Same story, other sources'),
        const SizedBox(height: 4),
        StoryLadder(articleId: articleId, onPaper: true, onOpen: (id) {
          Navigator.of(context).pop();
          onOpen(id);
        }),
      ]);
}
