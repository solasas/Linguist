import 'package:flutter/material.dart';

import '../../../design/design.dart';
import 'onboarding_scaffold.dart';

/// Daily goal choices in minutes.
class GoalOptions extends StatelessWidget {
  const GoalOptions({super.key, required this.choices, required this.selected, required this.onSelected});

  static const _notes = {5: 'One short story', 10: 'A story and a few words', 15: 'Read, practise and a lesson',
      20: 'The full day'};

  final List<int> choices;
  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const Hairline(),
      for (final minutes in choices)
        ChoiceRow(
          key: Key('goal-$minutes'),
          lead: '$minutes min a day',
          note: _notes[minutes],
          selected: selected == minutes,
          onTap: () => onSelected(minutes),
        ),
    ]);
  }
}
