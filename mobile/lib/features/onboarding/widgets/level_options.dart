import 'package:flutter/material.dart';

import '../../../core/labels.dart';
import '../../../design/design.dart';

/// The CEFR ladder: one row per level, the chosen one marked with the highlighter.
class LevelOptions extends StatelessWidget {
  const LevelOptions({super.key, required this.levels, required this.selected, required this.onLevel});

  final List<String> levels;
  final String? selected;
  final ValueChanged<String> onLevel;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Container(height: 1.5, color: Palette.ruleStrong),
      for (final level in levels)
        _LevelRow(level: level, selected: level == selected, onTap: () => onLevel(level)),
    ]);
  }
}

class _LevelRow extends StatelessWidget {
  const _LevelRow({required this.level, required this.selected, required this.onTap});

  final String level;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: '$level. ${cefrCanDo(level)}',
      excludeSemantics: true,
      child: InkWell(
        key: Key('level-$level'),
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 64),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          decoration: selected
              ? const BoxDecoration(gradient: Palette.highlighter, borderRadius: Palette.markerRadius)
              : const BoxDecoration(border: Border(bottom: BorderSide(color: Palette.rule, width: 1))),
          child: Row(children: [
            SizedBox(
              width: 64,
              child: Text(level,
                  style: Typo.headlineM.copyWith(fontSize: 36, fontStyle: selected ? FontStyle.italic : FontStyle.normal)),
            ),
            Expanded(
              child: Text(cefrCanDo(level),
                  style: Typo.body.copyWith(
                    fontSize: 16,
                    color: selected ? Palette.ink : Palette.inkMuted,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                  )),
            ),
            if (selected) const Icon(Icons.check, color: Palette.ink, size: 24),
          ]),
        ),
      ),
    );
  }
}
