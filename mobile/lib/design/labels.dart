import 'package:flutter/material.dart';

import 'tokens.dart';

/// Mono uppercase label, e.g. "01 — LEAD STORY" (vermilion) or "BY THE NUMBERS" (ink).
class Kicker extends StatelessWidget {
  const Kicker(this.text, {super.key, this.color = Palette.ink, this.size = 11});

  final String text;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) =>
      Text(text.toUpperCase(), style: Typo.kicker.copyWith(color: color, fontSize: size));
}

/// A section label with a strong newspaper rule under it.
class SectionLabel extends StatelessWidget {
  const SectionLabel(this.text, {super.key, this.trailing, this.ruleWidth = 2});

  final String text;
  final String? trailing;
  final double ruleWidth;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(children: [
          Expanded(child: Kicker(text)),
          if (trailing != null) Kicker(trailing!, color: Palette.inkMuted),
        ]),
        const SizedBox(height: 8),
        Container(height: ruleWidth, color: Palette.ruleStrong),
      ],
    );
  }
}

/// Masthead double rule (thick over thin).
class DoubleRule extends StatelessWidget {
  const DoubleRule({super.key});

  @override
  Widget build(BuildContext context) => Column(children: [
        Container(height: 3, color: Palette.ruleStrong),
        const SizedBox(height: 5),
        Container(height: 1, color: Palette.ruleStrong),
      ]);
}
