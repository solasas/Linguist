import 'package:flutter/material.dart';

import '../../../core/labels.dart';
import '../../../design/design.dart';

/// A pill switch with one segment per language, shown by its own name (Deutsch / Français).
class LanguageOptions extends StatelessWidget {
  const LanguageOptions({super.key, required this.tags, required this.selected, required this.onSelected});

  final List<String> tags;
  final String? selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        border: Border.all(color: Palette.ink, width: 1.5),
        borderRadius: BorderRadius.circular(Radii.chip),
      ),
      child: Row(children: [
        for (final tag in tags)
          Expanded(
            child: Semantics(
              selected: tag == selected,
              button: true,
              label: languageName(tag),
              excludeSemantics: true,
              child: InkWell(
                key: Key('language-$tag'),
                borderRadius: BorderRadius.circular(Radii.chip),
                onTap: () => onSelected(tag),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  height: 50,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: tag == selected ? Palette.ink : null,
                    borderRadius: BorderRadius.circular(Radii.chip),
                  ),
                  child: Text(nativeLanguageName(tag),
                      style: Typo.headlineS.copyWith(fontSize: 26, color: tag == selected ? Palette.onInk : Palette.ink)),
                ),
              ),
            ),
          ),
      ]),
    );
  }
}
