import 'package:flutter/material.dart';

/// A small heading with text under it, used in the explanation sheets.
class LabeledText extends StatelessWidget {
  const LabeledText({super.key, required this.label, required this.text, this.italic = false});

  final String label;
  final String text;
  final bool italic;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: theme.textTheme.labelLarge?.copyWith(color: theme.colorScheme.primary)),
          const SizedBox(height: 2),
          Text(text, style: italic ? const TextStyle(fontStyle: FontStyle.italic) : null),
        ],
      ),
    );
  }
}
