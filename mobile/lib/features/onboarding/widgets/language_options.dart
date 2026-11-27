import 'package:flutter/material.dart';

import '../../../core/labels.dart';

/// One radio row per language tag, shown by name.
class LanguageOptions extends StatelessWidget {
  const LanguageOptions({super.key, required this.tags, required this.selected, required this.onSelected});

  final List<String> tags;
  final String? selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return RadioGroup<String>(
      groupValue: selected,
      onChanged: (tag) => tag == null ? null : onSelected(tag),
      child: Column(
        children: [
          for (final tag in tags)
            RadioListTile<String>(key: Key('language-$tag'), value: tag, title: Text(languageName(tag))),
        ],
      ),
    );
  }
}
