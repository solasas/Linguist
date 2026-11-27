import 'package:flutter/material.dart';

import 'tokens.dart';

/// Segmented progress: done segments in ink (or highlighter on ink), the current one highlighted.
class Segments extends StatelessWidget {
  const Segments({super.key, required this.total, required this.done, this.current, this.onInk = false, this.height = 6});

  final int total;
  final int done; // segments fully done
  final int? current; // index highlighted as "now"
  final bool onInk;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      for (var i = 0; i < total; i++) ...[
        if (i > 0) const SizedBox(width: 5),
        Expanded(
          child: Container(
            height: height,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(height),
              color: i == current
                  ? null
                  : i < done
                      ? (onInk ? null : Palette.ink)
                      : (onInk ? Palette.inkRaised : Palette.rule),
              gradient: i == current || (onInk && i < done) ? Palette.highlighter : null,
              border: i == current && !onInk ? Border.all(color: Palette.ink, width: 1.5) : null,
            ),
          ),
        ),
      ],
    ]);
  }
}

/// A rounded gradient bar on ink (today's minutes).
class GradientBar extends StatelessWidget {
  const GradientBar({super.key, required this.value, this.height = 10});

  final double value; // 0..1
  final double height;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(height),
      child: SizedBox(
        height: height,
        child: Stack(children: [
          Container(color: Palette.inkRaised),
          FractionallySizedBox(
            widthFactor: value.clamp(0, 1).toDouble(),
            child: Container(decoration: const BoxDecoration(gradient: Palette.highlighter)),
          ),
        ]),
      ),
    );
  }
}
