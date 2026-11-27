import 'package:flutter/material.dart';

import '../../../core/labels.dart';
import '../onboarding_controller.dart';

/// CEFR levels with one-line descriptions, plus "Not sure" (starts at [notSureLevel]).
class LevelOptions extends StatelessWidget {
  const LevelOptions({
    super.key,
    required this.levels,
    required this.selected,
    required this.notSure,
    required this.onLevel,
    required this.onNotSure,
  });

  static const _notSureValue = 'not-sure';

  final List<String> levels;
  final String? selected;
  final bool notSure;
  final ValueChanged<String> onLevel;
  final VoidCallback onNotSure;

  @override
  Widget build(BuildContext context) {
    return RadioGroup<String>(
      groupValue: notSure ? _notSureValue : selected,
      onChanged: (value) {
        if (value == _notSureValue) {
          onNotSure();
        } else if (value != null) {
          onLevel(value);
        }
      },
      child: Column(
        children: [
          for (final level in levels)
            RadioListTile<String>(
              key: Key('level-$level'),
              value: level,
              title: Text(level),
              subtitle: Text(cefrDescriptions[level] ?? ''),
            ),
          const RadioListTile<String>(
            key: Key('level-not-sure'),
            value: _notSureValue,
            title: Text('Not sure'),
            subtitle: Text('Start at $notSureLevel; you can change it later'),
          ),
        ],
      ),
    );
  }
}
