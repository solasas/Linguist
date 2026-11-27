import 'package:flutter/material.dart';

import '../../../design/design.dart';

/// The welcome screen's three tilted headline clippings (decorative sample content).
class Clippings extends StatelessWidget {
  const Clippings({super.key});

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: SizedBox(
        height: 230,
        child: Stack(clipBehavior: Clip.none, children: [
          Positioned(
            left: 0,
            right: 30,
            top: 0,
            child: Transform.rotate(
              angle: -0.05,
              child: _Clipping(
                background: Palette.paperRaised,
                shadow: Palette.ink,
                kicker: 'BERLIN · B1',
                kickerColor: Palette.inkMuted,
                child: Text.rich(TextSpan(children: [
                  const TextSpan(text: 'Die '),
                  WidgetSpan(
                    alignment: PlaceholderAlignment.baseline,
                    baseline: TextBaseline.alphabetic,
                    child: Highlighter(child: Text('Welt', style: Typo.headlineS.copyWith(fontSize: 30))),
                  ),
                  const TextSpan(text: ' in einem Satz.'),
                ]), style: Typo.headlineS.copyWith(fontSize: 30)),
              ),
            ),
          ),
          Positioned(
            left: 90,
            right: 0,
            top: 92,
            child: Transform.rotate(
              angle: 0.03,
              child: _Clipping(
                background: Palette.ink,
                shadow: Palette.vermilion,
                kicker: 'PARIS · A2',
                kickerColor: Palette.onInkMuted,
                child: Text.rich(TextSpan(children: [
                  TextSpan(text: 'Le monde,', style: Typo.headlineS.copyWith(fontStyle: FontStyle.italic, color: Palette.onInk, fontSize: 30)),
                  TextSpan(text: ' mot par mot.', style: Typo.headlineS.copyWith(color: Palette.onInk, fontSize: 30)),
                ])),
              ),
            ),
          ),
          Positioned(
            left: 26,
            top: 182,
            child: Transform.rotate(
              angle: -0.02,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                color: Palette.vermilion,
                child: Text('+1 WORD SAVED · der Haushalt', style: Typo.kicker.copyWith(color: Palette.ink)),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}

class _Clipping extends StatelessWidget {
  const _Clipping({required this.background, required this.shadow, required this.kicker, required this.kickerColor, required this.child});

  final Color background;
  final Color shadow;
  final String kicker;
  final Color kickerColor;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 16),
      decoration: BoxDecoration(
        color: background,
        border: Border.all(color: Palette.ink, width: 1.5),
        boxShadow: [BoxShadow(color: shadow, offset: const Offset(6, 6))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(kicker, style: Typo.micro.copyWith(color: kickerColor)),
        const SizedBox(height: 4),
        child,
      ]),
    );
  }
}
