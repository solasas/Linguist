import 'package:flutter/material.dart';

import '../../../core/labels.dart';
import '../../../design/design.dart';

class InterestChips extends StatelessWidget {
  const InterestChips({super.key, required this.suggestions, required this.selected, required this.onToggle});

  final List<String> suggestions;
  final List<String> selected;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final interest in suggestions)
          OutlineChip(
            key: Key('interest-$interest'),
            label: capitalize(interest),
            selected: selected.contains(interest),
            onPressed: () => onToggle(interest),
          ),
      ],
    );
  }
}
