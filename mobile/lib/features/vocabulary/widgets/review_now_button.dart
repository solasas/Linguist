import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../design/design.dart';

/// The highlighter card: "N due today", about how long, and "Start review".
class ReviewNowButton extends StatelessWidget {
  const ReviewNowButton({super.key, required this.dueCount});

  /// Rough time per card, for "About N minutes".
  static const secondsPerCard = 15;

  final int dueCount;

  @override
  Widget build(BuildContext context) {
    final minutes = (dueCount * secondsPerCard / 60).ceil();
    return Container(
      padding: const EdgeInsets.fromLTRB(22, 18, 14, 18),
      decoration: BoxDecoration(
        gradient: dueCount == 0 ? null : Palette.highlighter,
        color: dueCount == 0 ? Palette.paperRaised : null,
        border: dueCount == 0 ? Border.all(color: Palette.rule) : null,
        borderRadius: BorderRadius.circular(Radii.cardLarge),
      ),
      child: Row(children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text.rich(
              dueCount == 0
                  ? const TextSpan(children: [
                      TextSpan(text: 'Nothing due. '),
                      TextSpan(text: 'Well done.', style: TextStyle(fontStyle: FontStyle.italic)),
                    ])
                  : TextSpan(children: [
                      TextSpan(text: '$dueCount due '),
                      const TextSpan(text: 'today', style: TextStyle(fontStyle: FontStyle.italic)),
                    ]),
              style: Typo.headlineS.copyWith(fontSize: 32),
            ),
            const SizedBox(height: 2),
            Text(dueCount == 0 ? 'New cards appear as you save words.' : 'About $minutes ${minutes == 1 ? 'minute' : 'minutes'}',
                style: Typo.body.copyWith(color: Palette.ink)),
          ]),
        ),
        if (dueCount > 0)
          FilledButton(
            key: const Key('review-now'),
            style: FilledButton.styleFrom(minimumSize: const Size(0, 56), padding: const EdgeInsets.symmetric(horizontal: 24)),
            onPressed: () => context.push('/review'),
            child: const Text('Start review'),
          ),
      ]),
    );
  }
}
