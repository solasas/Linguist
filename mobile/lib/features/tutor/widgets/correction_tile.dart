import 'package:flutter/material.dart';

import '../../../api/export.dart';
import '../correction_diff.dart';

/// "original → corrected" with the changed words highlighted, and the explanation.
class CorrectionTile extends StatelessWidget {
  const CorrectionTile({super.key, required this.correction});

  final Correction correction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final highlight = TextStyle(
      fontWeight: FontWeight.bold,
      color: colors.onTertiaryContainer,
      backgroundColor: colors.tertiaryContainer,
    );
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(
            TextSpan(children: [
              TextSpan(
                text: correction.original,
                style: TextStyle(decoration: TextDecoration.lineThrough, color: colors.error),
              ),
              const TextSpan(text: '  →  '),
              for (final w in correctedWords(correction.original, correction.corrected))
                TextSpan(text: w.text, style: w.changed ? highlight : null),
            ]),
            key: const Key('correction-text'),
          ),
          Text(correction.explanation, style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }
}
