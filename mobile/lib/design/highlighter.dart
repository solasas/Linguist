import 'package:flutter/material.dart';

import 'tokens.dart';

/// A highlighter stroke behind [child] (saved words, selected rows, correct answers).
class Highlighter extends StatelessWidget {
  const Highlighter({super.key, required this.child, this.padding = const EdgeInsets.symmetric(horizontal: 4)});

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(gradient: Palette.highlighter, borderRadius: Palette.markerRadius),
      child: Padding(padding: padding, child: child),
    );
  }
}

/// Text filled with the highlighter gradient (the streak numeral).
class GradientText extends StatelessWidget {
  const GradientText(this.text, {super.key, required this.style});

  final String text;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => Palette.highlighter.createShader(bounds),
      child: Text(text, style: style.copyWith(color: Colors.white)),
    );
  }
}

/// Inline text style for a highlighted word inside running text.
TextStyle highlighted(TextStyle base) => base.copyWith(
      background: Paint()
        ..shader = Palette.highlighter.createShader(const Rect.fromLTWH(0, 0, 160, 30)),
      color: Palette.ink,
    );
