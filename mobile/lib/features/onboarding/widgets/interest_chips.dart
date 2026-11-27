import 'package:flutter/material.dart';

import '../../../core/labels.dart';
import '../../../design/design.dart';

/// Topic pills: outlined, or highlighted with a check when chosen.
class InterestChips extends StatelessWidget {
  const InterestChips({super.key, required this.suggestions, required this.selected, required this.onToggle});

  final List<String> suggestions;
  final List<String> selected;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final interest in suggestions)
          _Pill(
            key: Key('interest-$interest'),
            label: capitalize(interest),
            selected: selected.contains(interest),
            onTap: () => onToggle(interest),
          ),
      ],
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({super.key, required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(Radii.chip),
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: Space.minTouch),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          decoration: BoxDecoration(
            gradient: selected ? Palette.highlighter : null,
            border: Border.all(color: Palette.ink, width: 1.5),
            borderRadius: BorderRadius.circular(Radii.chip),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            if (selected) ...[const Icon(Icons.check, size: 18, color: Palette.ink), const SizedBox(width: 6)],
            Text(label, style: Typo.button.copyWith(fontSize: 15, color: Palette.ink, fontWeight: FontWeight.w600)),
          ]),
        ),
      ),
    );
  }
}
