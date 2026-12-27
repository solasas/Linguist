import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../design/design.dart';
import '../reader_settings.dart';
import 'reader_sheet.dart';

/// "Aa": text size, read-aloud speed and English under every sentence.
class ReadingSettingsSheet extends ConsumerWidget {
  const ReadingSettingsSheet({super.key, required this.explanationLanguage, this.articleLanguage = ''});

  final String explanationLanguage; // e.g. "English"
  final String articleLanguage; // BCP 47; Hindi adds the English letters switch

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(readerSettingsProvider);
    final controller = ref.read(readerSettingsProvider.notifier);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const SheetHeader('Reading'),
      Semantics(
        toggled: settings.showTranslations,
        child: InkWell(
          key: const Key('translation-mode'),
          onTap: () => controller.setShowTranslations(!settings.showTranslations),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(children: [
              Expanded(
                child: Text('$explanationLanguage under every sentence',
                    style: Typo.body(16, weight: 600, color: Signal.textOnPaper)),
              ),
              _Box(on: settings.showTranslations),
            ]),
          ),
        ),
      ),
      if (articleLanguage == 'hi')
        Semantics(
          toggled: settings.showRomanization,
          child: InkWell(
            key: const Key('romanization-mode'),
            onTap: () => controller.setShowRomanization(!settings.showRomanization),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(children: [
                Expanded(
                  child: Text('Hindi in English letters', style: Typo.body(16, weight: 600, color: Signal.textOnPaper)),
                ),
                _Box(on: settings.showRomanization),
              ]),
            ),
          ),
        ),
      const SizedBox(height: 14),
      Text('Text size', style: Typo.body(14, color: Signal.textOnPaperMuted)),
      const SizedBox(height: 8),
      Wrap(spacing: 8, runSpacing: 8, children: [
        for (final e in textScales.entries)
          _Choice(
            key: Key('text-size-${e.key}'),
            label: e.key,
            selected: settings.textScale == e.value,
            onTap: () => controller.setTextScale(e.value),
          ),
      ]),
      const SizedBox(height: 18),
      Text('Listening speed', style: Typo.body(14, color: Signal.textOnPaperMuted)),
      const SizedBox(height: 8),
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

class _Box extends StatelessWidget {
  const _Box({required this.on});

  final bool on;

  @override
  Widget build(BuildContext context) => Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(color: on ? Signal.ink : null, border: Border.all(color: Signal.textOnPaper)),
        child: on ? const Icon(Icons.check, size: 20, color: Signal.signal) : null,
      );
}

class _Choice extends StatelessWidget {
  const _Choice({super.key, required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        selected: selected,
        child: Material(
          color: selected ? Signal.ink : Colors.transparent,
          shape: const RoundedRectangleBorder(side: BorderSide(color: Signal.textOnPaper)),
          child: InkWell(
            onTap: onTap,
            child: Container(
              constraints: const BoxConstraints(minHeight: Space.minTouch),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              alignment: Alignment.center,
              child: Text(label, style: Typo.body(14, weight: 600, color: selected ? Signal.signal : Signal.textOnPaper)),
            ),
          ),
        ),
      );
}
