import 'package:flutter/material.dart';

import '../../../core/dates.dart';
import '../../../design/design.dart';
import '../progress_data.dart';

/// Articles read per day as a strip of squares: none, some (1), more (2+); today in ink.
class ActivityStrip extends StatelessWidget {
  const ActivityStrip({super.key, required this.days});

  final List<DayStat> days; // oldest first; the last one is today

  static Color colorFor(int count, {required bool today}) {
    if (today) return Palette.ink;
    if (count <= 0) return Palette.empty;
    if (count == 1) return Palette.highlightSoft;
    return Palette.highlightB;
  }

  @override
  Widget build(BuildContext context) {
    final today = days.isEmpty ? 0 : days.last.count;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        Expanded(child: Kicker('Articles read · ${days.length} days')),
        Kicker('Today · $today', color: Palette.inkMuted),
      ]),
      const SizedBox(height: 12),
      Row(children: [
        for (var i = 0; i < days.length; i++) ...[
          if (i > 0) const SizedBox(width: 5),
          Expanded(
            child: Tooltip(
              message: '${shortDate(days[i].date)}: ${days[i].count} ${days[i].count == 1 ? 'article' : 'articles'}',
              child: AspectRatio(
                aspectRatio: 1,
                child: Container(
                  key: Key('day-$i'),
                  decoration: BoxDecoration(
                    color: colorFor(days[i].count, today: i == days.length - 1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
            ),
          ),
        ],
      ]),
    ]);
  }
}
