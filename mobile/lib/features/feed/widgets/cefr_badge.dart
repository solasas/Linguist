import 'package:flutter/material.dart';

import '../../../design/design.dart';

/// A CEFR level, e.g. "B1", as a small outlined mono label.
class CefrBadge extends StatelessWidget {
  const CefrBadge({super.key, required this.level, this.color = Palette.ink});

  final String level;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(border: Border.all(color: color, width: 1.2), borderRadius: BorderRadius.circular(Radii.chip)),
      child: Text(level, style: Typo.micro.copyWith(color: color)),
    );
  }
}
