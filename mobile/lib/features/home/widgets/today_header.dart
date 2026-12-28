import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/dates.dart';
import '../../../core/labels.dart';
import '../../../design/design.dart';
import '../../onboarding/profile_repository.dart';
import '../../progress/progress_repository.dart';
import '../greeting.dart';

/// "Good morning", "Good afternoon" or "Good evening" for the local hour.
String partOfDay(DateTime now) => now.hour < 12 ? 'Good morning' : (now.hour < 18 ? 'Good afternoon' : 'Good evening');

/// Wordmark, date and language, profile button, greeting (see [greetingProvider]) and the Today / Practise / Streak strip.
class TodayHeader extends ConsumerWidget {
  const TodayHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider).value;
    final progress = ref.watch(progressProvider).value;
    final now = ref.watch(clockProvider)();
    final name = profile?.displayName;
    final goal = progress?.dailyGoalMinutes ?? profile?.dailyGoalMinutes ?? 10;
    final minutes = progress?.todayMinutes ?? 0;
    final due = progress?.wordsDue ?? 0;
    final streak = progress?.streakDays ?? 0;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        const Wordmark(),
        const Spacer(),
        SquareIconButton(
          key: const Key('open-profile'),
          icon: CupertinoIcons.person_crop_circle,
          size: 44,
          align: Alignment.centerRight,
          tooltip: 'Profile',
          onPressed: () => context.push('/profile'),
        ),
      ]),
      const SizedBox(height: 20),
      AnimatedSize(
        duration: const Duration(milliseconds: 200),
        alignment: Alignment.topLeft,
        child: ref.watch(greetingProvider)
            ? Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(name == null ? partOfDay(now) : '${partOfDay(now)}, $name',
                    key: const Key('greeting'), style: Typo.greeting),
              )
            : const SizedBox(width: double.infinity),
      ),
      Label([dateline(now), if (profile != null) languageName(profile.targetLanguage)].join(' · ')),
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
          semantics: '$streak-day streak',
          onTap: () => context.go('/progress'),
        ),
      ]),
    ]);
  }
}
