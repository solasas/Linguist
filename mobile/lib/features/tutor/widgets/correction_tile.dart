import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../api/export.dart';
import '../../../core/widgets/hindi_text.dart';
import '../../../design/design.dart';
import '../correction_diff.dart';

/// "ONE SMALL FIX": the learner's sentence with the wrong words struck in red and the fix in green, and why.
class CorrectionTile extends ConsumerWidget {
  const CorrectionTile({super.key, required this.correction, required this.sentence});

  final Correction correction;
  final String sentence; // the learner's whole message

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final at = sentence.toLowerCase().indexOf(correction.original.toLowerCase());
    final before = at < 0 ? '' : sentence.substring(0, at);
    final after = at < 0 ? '' : sentence.substring(at + correction.original.length);
    final struck = Typo.body(18, color: Signal.error)
        .copyWith(decoration: TextDecoration.lineThrough, decorationColor: Signal.error);
    final fix = Typo.body(18, weight: 700, color: Signal.success);
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text.rich(
          TextSpan(children: [
            TextSpan(text: ref.shown(before)),
            TextSpan(
                text: ref.shown(at < 0 ? correction.original : sentence.substring(at, at + correction.original.length)),
                style: struck),
            const TextSpan(text: ' '),
            for (final w in correctedWords(correction.original, correction.corrected))
              TextSpan(text: ref.shown(w.text), style: w.changed ? fix.copyWith(fontWeight: FontWeight.bold) : fix.copyWith(fontWeight: FontWeight.w400, color: Signal.text)),
            TextSpan(text: ref.shown(after)),
          ]),
          key: const Key('correction-text'),
          style: Typo.body(18, height: 1.35),
        ),
        const SizedBox(height: 6),
        HindiText(correction.explanation, style: Typo.body(15, height: 1.45, color: Signal.textSoft)),
      ]),
    );
  }
}
