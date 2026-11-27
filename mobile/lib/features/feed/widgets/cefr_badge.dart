import 'package:flutter/material.dart';

/// The article's estimated CEFR level, e.g. "B1".
class CefrBadge extends StatelessWidget {
  const CefrBadge({super.key, required this.level});

  final String level;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(color: colors.secondaryContainer, borderRadius: BorderRadius.circular(8)),
      child: Text(level,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(color: colors.onSecondaryContainer)),
    );
  }
}
