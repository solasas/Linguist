import 'package:flutter/material.dart';

import '../../../core/labels.dart';
import '../../../design/design.dart';
import 'onboarding_scaffold.dart';

/// One row per language tag, shown by its own name with the English name under it.
class LanguageOptions extends StatelessWidget {
  const LanguageOptions({super.key, required this.tags, required this.selected, required this.onSelected});

  final List<String> tags;
  final String? selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const Hairline(),
      for (final tag in tags)
        ChoiceRow(
          key: Key('language-$tag'),
          lead: nativeLanguageName(tag),
          note: nativeLanguageName(tag) == languageName(tag) ? null : languageName(tag),
          semanticsLabel: languageName(tag),
          selected: selected == tag,
          onTap: () => onSelected(tag),
        ),
    ]);
  }
}
