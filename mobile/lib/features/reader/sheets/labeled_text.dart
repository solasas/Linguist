import 'package:flutter/material.dart';

import '../../../core/widgets/hindi_text.dart';
import '../../../design/design.dart';

/// A small muted heading ("It means") with text under it, on paper.
class LabeledText extends StatelessWidget {
  const LabeledText({super.key, required this.label, required this.text, this.strong = false});

  final String label;
  final String text;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HindiText(label, style: Typo.body(14, color: Signal.textOnPaperMuted)),
          if (text.isNotEmpty) ...[
            const SizedBox(height: 4),
            HindiText(text,
                style: strong
                    ? Typo.body(22, weight: 700, height: 1.25, color: Signal.textOnPaper)
                    : Typo.body(16, height: 1.5, color: Signal.textOnPaper)),
          ],
        ],
      ),
    );
  }
}
