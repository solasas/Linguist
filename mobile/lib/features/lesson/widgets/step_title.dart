import 'package:flutter/material.dart';

import '../../../design/design.dart';

/// Vermilion kicker over a big serif line; the last word of the line is set in italic.
class StepTitle extends StatelessWidget {
  const StepTitle({super.key, required this.kicker, required this.title, this.italicLastWord = true, this.size = 40});

  final String kicker;
  final String title;
  final bool italicLastWord;
  final double size;

  @override
  Widget build(BuildContext context) {
    final cut = italicLastWord ? title.trimRight().lastIndexOf(' ') : -1;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Kicker(kicker, color: Palette.vermilionText),
      const SizedBox(height: 12),
      Text.rich(
        cut <= 0
            ? TextSpan(text: title)
            : TextSpan(children: [
                TextSpan(text: title.substring(0, cut + 1)),
                TextSpan(text: title.substring(cut + 1), style: const TextStyle(fontStyle: FontStyle.italic)),
              ]),
        semanticsLabel: title,
        style: Typo.headlineL.copyWith(fontSize: size),
      ),
    ]);
  }
}
