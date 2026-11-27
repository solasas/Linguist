import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/labels.dart';
import '../../../design/design.dart';
import '../progress_data.dart';

/// The most frequent kinds of mistakes (last 14 days); tapping one starts a tutor chat focused on it.
class WeakAreasList extends StatelessWidget {
  const WeakAreasList({super.key, required this.areas});

  final List<WeakAreaStat> areas;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const SectionLabel('Your weak spots · 14 days', ruleWidth: 1.5),
      if (areas.isEmpty)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Text('No mistakes recorded in the last 14 days. Chat with the tutor to find your weak spots.',
              style: Typo.body),
        ),
      for (final area in areas)
        Semantics(
          button: true,
          label: '${mistakeCategoryLabel(area.category)}, ${area.count} ${area.count == 1 ? 'mistake' : 'mistakes'}. '
              'Practise with the tutor',
          excludeSemantics: true,
          child: InkWell(
            key: Key('weak-${area.category}'),
            onTap: () => context.push('/chat?focus=${area.category}'),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Palette.rule))),
              child: Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
                Flexible(child: Text(mistakeCategoryLabel(area.category), style: Typo.listWord.copyWith(fontSize: 30))),
                const SizedBox(width: 8),
                Text('× ${area.count}', style: Typo.micro.copyWith(fontSize: 12)),
                const Spacer(),
                Text('Practise', style: Typo.button.copyWith(color: Palette.ink, fontWeight: FontWeight.w700)),
                const SizedBox(width: 4),
                const Icon(Icons.arrow_forward, size: 18, color: Palette.ink),
              ]),
            ),
          ),
        ),
    ]);
  }
}
