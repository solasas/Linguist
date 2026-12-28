import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../design/design.dart';
import '../reader_settings.dart';
import 'reader_sheet.dart';

/// "Aa": text size, read-aloud speed, easier sentences and English under every sentence.
class ReadingSettingsSheet extends ConsumerWidget {
  const ReadingSettingsSheet({super.key, required this.explanationLanguage, this.articleLanguage = ''});

  final String explanationLanguage; // e.g. "English"
  final String articleLanguage; // BCP 47; Hindi adds the choice of script

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(readerSettingsProvider);
    final controller = ref.read(readerSettingsProvider.notifier);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const SheetHeader('Reading'),
      _Switch(
        key: const Key('easier-mode'),
        label: 'Make hard sentences easier',
        on: settings.easier,
        onTap: () => controller.setEasier(!settings.easier),
      ),
      _Switch(
        key: const Key('translation-mode'),
        label: '$explanationLanguage under every sentence',
        on: settings.showTranslations,
        onTap: () => controller.setShowTranslations(!settings.showTranslations),
      ),
      if (articleLanguage == 'hi') ...[
        const SizedBox(height: 8),
        Text('Show Hindi in', style: Typo.body(14, color: Signal.textOnPaperMuted)),
        const SizedBox(height: 8),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final script in HindiScript.values)
            _Choice(
              key: Key('script-${script.name}'),
              label: script.label,
              selected: settings.hindiScript == script,
              onTap: () => controller.setHindiScript(script),
            ),
        ]),
      ],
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
      Wrap(spacing: 8, runSpacing: 8, children: [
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

class _Switch extends StatelessWidget {
  const _Switch({super.key, required this.label, required this.on, required this.onTap});

  final String label;
  final bool on;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
        enabled: true,
        toggled: on,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(children: [
              Expanded(child: Text(label, style: Typo.body(16, weight: 600, color: Signal.textOnPaper))),
              _Box(on: on),
            ]),
          ),
        ),
      );
}

class _Box extends StatelessWidget {
  const _Box({required this.on});

  final bool on;

  @override
  Widget build(BuildContext context) => Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(
            color: on ? Signal.ink : null, borderRadius: Corners.small, border: Border.all(color: Signal.textOnPaperMuted)),
        child: on ? const Icon(Icons.check, size: 18, color: Signal.paper) : null,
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
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
              borderRadius: Corners.control, side: BorderSide(color: selected ? Signal.ink : Signal.paperRule)),
          child: InkWell(
            onTap: onTap,
            child: Container(
              constraints: const BoxConstraints(minHeight: Space.minTouch),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              // as wide as its label, so the choices sit side by side
              child: Center(
                widthFactor: 1,
                heightFactor: 1,
                child: Text(label,
                    style: Typo.body(14, weight: 600, color: selected ? Signal.paper : Signal.textOnPaper)),
              ),
            ),
          ),
        ),
      );
}
