import 'package:flutter/material.dart';

import '../../../api/export.dart';
import '../../../core/labels.dart';
import '../../../design/design.dart';
import '../correction_diff.dart';

/// Editor's note: the original struck through in vermilion, the corrected words highlighted, and why.
class CorrectionTile extends StatelessWidget {
  const CorrectionTile({super.key, required this.correction});

  final Correction correction;

  @override
  Widget build(BuildContext context) {
    const highlight = TextStyle(fontWeight: FontWeight.bold, backgroundColor: Palette.highlightA);
    final category = correction.category.json;
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            ["Editor's note", if (category != null) mistakeCategoryLabel(category)].join(' · ').toUpperCase(),
            style: Typo.micro.copyWith(color: Palette.vermilionText, fontSize: 11, letterSpacing: 1.8),
          ),
          const SizedBox(height: 6),
          Text.rich(
            TextSpan(children: [
              TextSpan(
                text: correction.original,
                style: const TextStyle(
                  decoration: TextDecoration.lineThrough,
                  decorationColor: Palette.vermilion,
                  decorationThickness: 2,
                  color: Palette.inkMuted,
                ),
              ),
              const TextSpan(text: '  '),
              for (final w in correctedWords(correction.original, correction.corrected))
                TextSpan(text: w.text, style: w.changed ? highlight : null),
            ]),
            key: const Key('correction-text'),
            style: Typo.listWord.copyWith(fontSize: 23),
          ),
          const SizedBox(height: 6),
          Text(correction.explanation, style: Typo.body.copyWith(color: Palette.inkBody)),
        ],
      ),
    );
  }
}
