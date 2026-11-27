import 'package:flutter/material.dart';

import '../../../design/design.dart';

/// Daily goal choices in minutes, as a ladder like the CEFR levels.
class GoalOptions extends StatelessWidget {
  const GoalOptions({super.key, required this.choices, required this.selected, required this.onSelected});

  static const _notes = {5: 'One short article', 10: 'An article and a few cards', 15: 'Read, review and a lesson', 20: 'The full edition'};

  final List<int> choices;
  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Container(height: 1.5, color: Palette.ruleStrong),
      for (final minutes in choices)
        Semantics(
          button: true,
          selected: minutes == selected,
          label: '$minutes minutes a day',
          excludeSemantics: true,
          child: InkWell(
            key: Key('goal-$minutes'),
            onTap: () => onSelected(minutes),
            child: Container(
              constraints: const BoxConstraints(minHeight: 64),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              decoration: minutes == selected
                  ? const BoxDecoration(gradient: Palette.highlighter, borderRadius: Palette.markerRadius)
                  : const BoxDecoration(border: Border(bottom: BorderSide(color: Palette.rule))),
              child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                SizedBox(
                  width: 92,
                  child: Text.rich(TextSpan(children: [
                    TextSpan(text: '$minutes', style: Typo.headlineM.copyWith(fontSize: 36)),
                    TextSpan(text: ' min', style: Typo.bodySmall.copyWith(color: Palette.ink)),
                  ])),
                ),
                Expanded(
                  child: Text(_notes[minutes] ?? '',
                      style: Typo.body.copyWith(
                        fontSize: 16,
                        color: minutes == selected ? Palette.ink : Palette.inkMuted,
                        fontWeight: minutes == selected ? FontWeight.w600 : FontWeight.w400,
                      )),
                ),
                if (minutes == selected) const Icon(Icons.check, color: Palette.ink),
              ]),
            ),
          ),
        ),
    ]);
  }
}
