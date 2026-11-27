import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../design/design.dart';
import '../../progress/progress_repository.dart';

/// Ink card: today's minutes against the goal, words due, "Review now" and "Talk to tutor".
class TodayCard extends ConsumerWidget {
  const TodayCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(progressProvider).value;
    final goal = progress?.dailyGoalMinutes ?? 10;
    final minutes = progress?.todayMinutes ?? 0;
    final due = progress?.wordsDue ?? 0;
    final segments = goal.clamp(1, 20);
    return Container(
      key: const Key('today-card'),
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 22),
      decoration: BoxDecoration(color: Palette.ink, borderRadius: BorderRadius.circular(Radii.card)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text('TODAY · ${minutes.clamp(0, 999)} OF $goal MIN',
            style: Typo.kicker.copyWith(color: Palette.onInkMuted, fontWeight: FontWeight.w500, letterSpacing: 2)),
        const SizedBox(height: 4),
        Text.rich(
          due == 0
              ? const TextSpan(children: [
                  TextSpan(text: 'No words due. '),
                  TextSpan(text: 'Read on.', style: TextStyle(fontStyle: FontStyle.italic)),
                ])
              : TextSpan(children: [
                  TextSpan(text: '$due ${due == 1 ? 'word' : 'words'}', style: const TextStyle(fontStyle: FontStyle.italic)),
                  TextSpan(text: due == 1 ? ' is waiting.' : ' are waiting.'),
                ]),
          style: Typo.headlineS.copyWith(color: Palette.onInk, fontSize: 32),
        ),
        const SizedBox(height: 18),
        Semantics(
          label: '$minutes of $goal minutes today',
          excludeSemantics: true,
          child: Segments(total: segments, done: (minutes * segments / goal).floor().clamp(0, segments), onInk: true),
        ),
        const SizedBox(height: 18),
        if (due == 0)
          HighlighterButton(
            key: const Key('open-tutor'),
            label: 'Talk to tutor',
            height: 54,
            onPressed: () => context.push('/chat'),
          )
        else
          Row(children: [
            Expanded(
              child: HighlighterButton(
                key: const Key('home-review-now'),
                label: 'Review now',
                height: 54,
                onPressed: () => context.push('/review'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OnInkOutlineButton(
                key: const Key('open-tutor'),
                label: 'Talk to tutor',
                height: 54,
                onPressed: () => context.push('/chat'),
              ),
            ),
          ]),
      ]),
    );
  }
}
