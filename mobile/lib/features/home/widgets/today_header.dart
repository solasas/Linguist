import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/dates.dart';
import '../../../design/design.dart';
import '../../onboarding/profile_repository.dart';
import '../../progress/progress_repository.dart';

/// "Morning", "Afternoon" or "Evening" for the local hour.
String partOfDay(DateTime now) => now.hour < 12 ? 'Morning' : (now.hour < 18 ? 'Afternoon' : 'Evening');

/// Wordmark, date and language, profile button, greeting and the Today / Practise / Streak strip.
class TodayHeader extends ConsumerWidget {
  const TodayHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider).value;
    final progress = ref.watch(progressProvider).value;
    final now = DateTime.now();
    final name = profile?.displayName;
    final goal = progress?.dailyGoalMinutes ?? profile?.dailyGoalMinutes ?? 10;
    final minutes = progress?.todayMinutes ?? 0;
    final due = progress?.wordsDue ?? 0;
    final streak = progress?.streakDays ?? 0;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        const Wordmark(),
        const SizedBox(width: 12),
        Expanded(
          child: Text([dateline(now), if (profile != null) profile.targetLanguage].join(' · ').toUpperCase(),
              textAlign: TextAlign.end, maxLines: 1, overflow: TextOverflow.ellipsis, style: Typo.label),
        ),
        const SizedBox(width: 14),
        SquareIconButton(
          key: const Key('open-profile'),
          icon: Icons.person_outline,
          tooltip: 'Profile',
          onPressed: () => context.push('/profile'),
        ),
      ]),
      const SizedBox(height: 26),
      Text(name == null ? '${partOfDay(now)}.' : '${partOfDay(now)}, $name.', key: const Key('greeting'), style: Typo.greeting),
      const SizedBox(height: 22),
      StatStrip(cells: [
        StatCell(
          label: 'Today',
          value: '$minutes/$goal',
          unit: 'min',
          semantics: '$minutes of $goal minutes today',
          footer: ProgressLine(value: goal == 0 ? 0 : minutes / goal, label: 'Daily goal'),
        ),
        StatCell(
          key: const Key('home-review-now'),
          label: 'Practise',
          value: '$due',
          unit: due == 1 ? 'word' : 'words',
          semantics: 'Practise $due ${due == 1 ? 'word' : 'words'}',
          onTap: due == 0 ? null : () => context.push('/review'),
        ),
        StatCell(
          key: const Key('home-streak'),
          label: 'Streak',
          value: '$streak',
          unit: streak == 1 ? 'day' : 'days',
          color: Signal.signal,
          semantics: '$streak-day streak',
          onTap: () => context.go('/progress'),
        ),
      ]),
    ]);
  }
}
