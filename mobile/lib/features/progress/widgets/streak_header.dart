import 'package:flutter/material.dart';

import '../../../core/labels.dart';
import '../progress_data.dart';

/// Streak, today's minutes against the daily goal, and the (self-reported) level.
class StreakHeader extends StatelessWidget {
  const StreakHeader({super.key, required this.progress, required this.language});

  final Progress progress;
  final String language;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final goal = progress.dailyGoalMinutes;
    final level = progress.cefrLevel;
    return Card(
      color: theme.colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.local_fire_department, size: 40, color: theme.colorScheme.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${progress.streakDays}-day streak', key: const Key('streak'),
                          style: theme.textTheme.headlineSmall),
                      Text(progress.activeToday ? 'You learned today.' : 'Learn today to keep it going.'),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(goal == null ? 'Today: ${progress.todayMinutes} min'
                : 'Today: ${progress.todayMinutes} of $goal min', key: const Key('today-minutes')),
            if (goal != null && goal > 0) ...[
              const SizedBox(height: 6),
              LinearProgressIndicator(value: (progress.todayMinutes / goal).clamp(0, 1).toDouble()),
            ],
            if (level != null) ...[
              const SizedBox(height: 12),
              Text('${languageName(language)} level: ${selfReportedLevel(level)}', key: const Key('level'),
                  style: theme.textTheme.bodySmall),
            ],
          ],
        ),
      ),
    );
  }
}
