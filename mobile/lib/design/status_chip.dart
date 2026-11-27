import 'package:flutter/material.dart';

import 'tokens.dart';

/// Word status: DUE (ink pill, lime text), "IN 3 DAYS" (mono text), ✓ MASTERED.
class StatusChip extends StatelessWidget {
  const StatusChip.due({super.key}) : kind = StatusKind.due, text = 'DUE';
  const StatusChip.scheduled(this.text, {super.key}) : kind = StatusKind.scheduled;
  const StatusChip.mastered({super.key}) : kind = StatusKind.mastered, text = 'MASTERED';

  final StatusKind kind;
  final String text;

  @override
  Widget build(BuildContext context) {
    switch (kind) {
      case StatusKind.due:
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(color: Palette.ink, borderRadius: BorderRadius.circular(Radii.chip)),
          child: Text(text, semanticsLabel: 'Due', style: Typo.kicker.copyWith(color: Palette.highlightB, fontSize: 12)),
        );
      case StatusKind.scheduled:
        return Text(text.toUpperCase(), style: Typo.kicker.copyWith(color: Palette.inkMuted));
      case StatusKind.mastered:
        return Row(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.check, size: 16, color: Palette.ink),
          const SizedBox(width: 4),
          Text(text, style: Typo.kicker),
        ]);
    }
  }
}

enum StatusKind { due, scheduled, mastered }
