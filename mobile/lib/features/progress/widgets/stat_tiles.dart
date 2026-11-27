import 'package:flutter/material.dart';

import '../progress_data.dart';
import 'stat_tile.dart';

class StatTiles extends StatelessWidget {
  const StatTiles({super.key, required this.progress});

  final Progress progress;

  @override
  Widget build(BuildContext context) {
    final score = progress.averageLessonScore;
    final tiles = [
      StatTile(key: const Key('tile-saved'), label: 'Words saved', value: '${progress.wordsSaved}',
          icon: Icons.bookmark_outline),
      StatTile(key: const Key('tile-mastered'), label: 'Words mastered', value: '${progress.wordsMastered}',
          icon: Icons.verified_outlined),
      StatTile(key: const Key('tile-due'), label: 'Words due', value: '${progress.wordsDue}', icon: Icons.style_outlined),
      StatTile(key: const Key('tile-lessons'), label: 'Lessons (7 days)', value: '${progress.lessonsCompleted}',
          icon: Icons.school_outlined),
      StatTile(key: const Key('tile-score'), label: 'Avg. score (7 days)',
          value: score == null ? '—' : '${(score * 100).round()}%', icon: Icons.grade_outlined),
    ];
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 0.95,
      mainAxisSpacing: 4,
      crossAxisSpacing: 4,
      children: tiles,
    );
  }
}
