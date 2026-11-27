import 'package:flutter/material.dart';

import '../../../core/labels.dart';
import '../../../design/design.dart';
import '../progress_data.dart';

/// Ink header: language and self-reported level, the streak as a gradient numeral, and today's minutes.
class StreakHeader extends StatelessWidget {
  const StreakHeader({super.key, required this.progress, required this.language});

  final Progress progress;
  final String language;

  @override
  Widget build(BuildContext context) {
    final p = progress;
    final goal = p.dailyGoalMinutes;
    final level = p.cefrLevel;
    return Container(
      padding: EdgeInsets.fromLTRB(Space.screenX, MediaQuery.paddingOf(context).top + 22, Space.screenX, 28),
      decoration: const BoxDecoration(
        color: Palette.ink,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  ['Your progress', if (language.isNotEmpty) languageName(language)].join(' · ').toUpperCase(),
                  style: Typo.kicker.copyWith(color: Palette.onInkMuted, fontWeight: FontWeight.w500, letterSpacing: 2),
                ),
              ),
              if (level != null)
                Text(
                  '$level SELF-REPORTED',
                  semanticsLabel: '${languageName(language)} level: ${selfReportedLevel(level)}',
                  style: Typo.kicker.copyWith(color: Palette.onInkMuted, fontWeight: FontWeight.w500, letterSpacing: 2),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Semantics(
            label: '${p.streakDays}-day streak',
            excludeSemantics: true,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Flexible(
                  flex: 3,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.bottomLeft,
                    child: GradientText('${p.streakDays}', style: Typo.heroNumeral.copyWith(fontSize: 190)),
                  ),
                ),
                const SizedBox(width: 12),
                Flexible(
                  flex: 2,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.bottomLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text.rich(
                        const TextSpan(
                          children: [
                            TextSpan(
                              text: 'day\n',
                              style: TextStyle(fontStyle: FontStyle.italic),
                            ),
                            TextSpan(text: 'streak'),
                          ],
                        ),
                        style: Typo.headlineL.copyWith(color: Palette.onInk, fontSize: 50, height: 0.95),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Expanded(
                child: Text(
                  p.activeToday ? 'Active today' : 'Learn today to keep it going.',
                  style: Typo.body.copyWith(color: Palette.onInk, fontSize: 17),
                ),
              ),
              Text(
                goal == null ? '${p.todayMinutes} min today' : '${p.todayMinutes} of $goal min',
                semanticsLabel: goal == null ? null : 'Today: ${p.todayMinutes} of $goal min',
                style: Typo.button.copyWith(color: Palette.onInk, fontWeight: FontWeight.w700, fontSize: 17),
              ),
            ],
          ),
          if (goal != null && goal > 0) ...[
            const SizedBox(height: 12),
            GradientBar(value: (p.todayMinutes / goal).clamp(0, 1).toDouble()),
          ],
        ],
      ),
    );
  }
}
