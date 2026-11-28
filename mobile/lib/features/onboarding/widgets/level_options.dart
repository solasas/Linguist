import 'package:flutter/material.dart';

import '../../../core/labels.dart';
import '../../../design/design.dart';
import 'onboarding_scaffold.dart';

/// CEFR levels with what the learner can do at each.
class LevelOptions extends StatelessWidget {
  const LevelOptions({super.key, required this.levels, required this.selected, required this.onLevel});

  final List<String> levels;
  final String? selected;
  final ValueChanged<String> onLevel;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const Hairline(),
      for (final level in levels)
        ChoiceRow(
          key: Key('level-$level'),
          lead: level,
          note: cefrCanDo(level),
          selected: selected == level,
          onTap: () => onLevel(level),
        ),
    ]);
  }
}
