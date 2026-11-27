import 'package:flutter/material.dart';

/// Daily goal choices in minutes.
class GoalOptions extends StatelessWidget {
  const GoalOptions({super.key, required this.choices, required this.selected, required this.onSelected});

  final List<int> choices;
  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final minutes in choices)
          ChoiceChip(
            key: Key('goal-$minutes'),
            label: Text('$minutes min'),
            selected: selected == minutes,
            onSelected: (_) => onSelected(minutes),
          ),
      ],
    );
  }
}
