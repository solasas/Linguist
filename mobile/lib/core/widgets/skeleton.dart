import 'package:flutter/material.dart';

import '../../design/tokens.dart';

/// Grey placeholder lines that pulse while content (e.g. an AI answer) is loading.
class Skeleton extends StatefulWidget {
  const Skeleton({super.key, this.lines = 4, this.lineHeight = 14, this.color});

  final int lines;
  final double lineHeight;
  final Color? color; // default: a rule on ink

  @override
  State<Skeleton> createState() => _SkeletonState();
}

class _SkeletonState extends State<Skeleton> with SingleTickerProviderStateMixin {
  late final AnimationController _pulse =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..repeat(reverse: true);

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.color ?? Signal.rule;
    return FadeTransition(
      key: const Key('skeleton'),
      opacity: Tween(begin: 0.4, end: 1.0).animate(_pulse),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < widget.lines; i++)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: FractionallySizedBox(
                widthFactor: i == widget.lines - 1 && widget.lines > 1 ? 0.6 : 1,
                child: Container(
                  height: widget.lineHeight,
                  decoration: BoxDecoration(color: color, borderRadius: Corners.small),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
