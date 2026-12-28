import 'package:flutter/material.dart';

import '../../../design/design.dart';
import '../progress_data.dart';

const _letters = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

String dayLabel(WeekDay d, {required bool today}) => today ? 'Today' : _letters[d.date.weekday - 1];

/// Seven short bars: active days in signal, today outlined while nothing is done yet, other days dark.
class WeekStrip extends StatelessWidget {
  const WeekStrip({super.key, required this.days});

  final List<WeekDay> days; // oldest first, today last

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      for (var i = 0; i < days.length; i++) ...[
        if (i > 0) const SizedBox(width: 6),
        Expanded(child: _day(days[i], today: i == days.length - 1)),
      ],
    ]);
  }

  Widget _day(WeekDay d, {required bool today}) {
    return Semantics(
      label: '${today ? 'Today' : _letters[d.date.weekday - 1]}: ${d.active ? 'done' : 'not yet'}',
      excludeSemantics: true,
      child: Column(children: [
        Container(
          key: Key('week-${d.date.toIso8601String().substring(0, 10)}'),
          height: 8,
          decoration: BoxDecoration(
            color: d.active ? Signal.signal : (today ? null : Signal.rule),
            borderRadius: Corners.small,
            border: today && !d.active ? Border.all(color: Signal.signal) : null,
          ),
        ),
        const SizedBox(height: 8),
        Text(dayLabel(d, today: today),
            style: Typo.body(12, weight: today ? 600 : 400, color: today ? Signal.text : Signal.textMuted)),
      ]),
    );
  }
}

/// Minutes per day: quiet bars, today's in paper, empty days as a 2px line.
class MinutesChart extends StatelessWidget {
  const MinutesChart({super.key, required this.days, this.height = 96});

  final List<WeekDay> days;
  final double height;

  @override
  Widget build(BuildContext context) {
    final most = days.fold(1, (m, d) => d.minutes > m ? d.minutes : m);
    return Semantics(
      label: 'Minutes a day: ${days.map((d) => d.minutes).join(', ')}',
      excludeSemantics: true,
      child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
        for (var i = 0; i < days.length; i++) ...[
          if (i > 0) const SizedBox(width: 8),
          Expanded(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Container(
                key: Key('bar-$i'),
                height: days[i].minutes == 0 ? 2 : (height * days[i].minutes / most).clamp(6, height),
                decoration: BoxDecoration(
                  color: days[i].minutes == 0 ? Signal.emptyBar : (i == days.length - 1 ? Signal.paper : Signal.ruleStrong),
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                ),
              ),
              const SizedBox(height: 8),
              Text(dayLabel(days[i], today: i == days.length - 1),
                  style: Typo.body(11, color: i == days.length - 1 ? Signal.text : Signal.textMuted)),
            ]),
          ),
        ],
      ]),
    );
  }
}
