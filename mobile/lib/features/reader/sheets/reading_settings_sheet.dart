import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../design/design.dart';
import '../reader_settings.dart';

/// The "Aa" menu: text size and read-aloud speed.
class ReadingSettingsSheet extends ConsumerWidget {
  const ReadingSettingsSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(readerSettingsProvider);
    final controller = ref.read(readerSettingsProvider.notifier);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Kicker('Text size', color: Palette.onInkMuted),
      const SizedBox(height: 10),
      Wrap(spacing: 8, runSpacing: 8, children: [
        for (final e in textScales.entries)
          _Choice(
            key: Key('text-size-${e.key}'),
            label: e.key,
            selected: settings.textScale == e.value,
            onTap: () => controller.setTextScale(e.value),
          ),
      ]),
      const SizedBox(height: 22),
      Kicker('Read-aloud speed', color: Palette.onInkMuted),
      const SizedBox(height: 10),
      Wrap(spacing: 8, children: [
        for (final s in speechSpeeds)
          _Choice(
            key: Key('speed-$s'),
            label: s == 1.0 ? 'Normal' : '${s}x',
            selected: settings.speed == s,
            onTap: () => controller.setSpeed(s),
          ),
      ]),
    ]);
  }
}

class _Choice extends StatelessWidget {
  const _Choice({super.key, required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: InkWell(
        borderRadius: BorderRadius.circular(Radii.chip),
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: Space.minTouch),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          decoration: BoxDecoration(
            gradient: selected ? Palette.highlighter : null,
            border: selected ? null : Border.all(color: Palette.borderOnInk),
            borderRadius: BorderRadius.circular(Radii.chip),
          ),
          child: Text(label,
              style: Typo.button.copyWith(fontSize: 15, color: selected ? Palette.ink : Palette.onInk)),
        ),
      ),
    );
  }
}
