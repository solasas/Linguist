import 'package:flutter/material.dart';

import 'tokens.dart';

/// The logo's symbol: an "L" that ends in a speech bubble's tail, with a dot for the word being said, on the yellow
/// that marks new words. Same shape as the app icon (tool/make_icons.py).
class LogoMark extends StatelessWidget {
  const LogoMark({super.key, this.size = 28});

  final double size;

  @override
  Widget build(BuildContext context) => CustomPaint(size: Size.square(size), painter: const _LogoPainter());
}

class _LogoPainter extends CustomPainter {
  const _LogoPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 1024);
    canvas.drawRRect(RRect.fromLTRBR(0, 0, 1024, 1024, const Radius.circular(230)), Paint()..color = Signal.signal);
    // the mark is 500 x 672 units, a little larger here than in the app icon because it is shown small
    canvas.translate(512 - 250 * 1.15, 520 - 336 * 1.15);
    canvas.scale(1.15);
    final ink = Paint()..color = Signal.ink;
    final letter = Path()
      ..addPolygon(const [
        Offset(18, 18), Offset(158, 18), Offset(158, 390), Offset(482, 390), //
        Offset(482, 530), Offset(172, 530), Offset(18, 654),
      ], true);
    canvas.drawPath(letter, ink);
    canvas.drawPath(
        letter,
        Paint() // rounds the outer corners
          ..color = Signal.ink
          ..style = PaintingStyle.stroke
          ..strokeWidth = 36
          ..strokeJoin = StrokeJoin.round);
    canvas.drawCircle(const Offset(400, 152), 100, ink);
  }

  @override
  bool shouldRepaint(_LogoPainter oldDelegate) => false;
}

/// The logo: the symbol and the name.
class Wordmark extends StatelessWidget {
  const Wordmark({super.key});

  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
        const LogoMark(),
        const SizedBox(width: 9),
        Text('linguist', style: Typo.wordmark, semanticsLabel: 'Linguist'),
      ]);
}

/// Small quiet label over a section, e.g. "Minutes a day".
class Label extends StatelessWidget {
  const Label(this.text, {super.key, this.color = Signal.textMuted, this.textAlign});

  final String text;
  final Color color;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) =>
      Text(text, textAlign: textAlign, style: Typo.label.copyWith(color: color));
}

/// The one main action on a screen: signal yellow, centred label (52 high).
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) =>
      FilledButton(onPressed: onPressed, child: Text(label, overflow: TextOverflow.ellipsis));
}

/// The main action on paper: ink with a paper label (48 high).
class InkButton extends StatelessWidget {
  const InkButton({super.key, required this.label, required this.onPressed, this.height = 48});

  final String label;
  final VoidCallback? onPressed;
  final double height;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    return Semantics(
      button: true,
      enabled: enabled,
      child: Material(
        color: Signal.ink,
        borderRadius: Corners.control,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: Container(
            height: height,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            alignment: Alignment.center,
            child: Text(label, overflow: TextOverflow.ellipsis,
                style: Typo.button.copyWith(color: enabled ? Signal.paper : Signal.textMuted)),
          ),
        ),
      ),
    );
  }
}

/// Plain icon button with a 44 touch area and a required label for screen readers.
class SquareIconButton extends StatelessWidget {
  const SquareIconButton({super.key, required this.icon, required this.tooltip, required this.onPressed,
      this.size = 44, this.onPaper = false, this.filled = false,
      this.align = Alignment.center, this.child});

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final double size;
  final bool onPaper;
  final bool filled; // signal fill
  final Alignment align; // left or right to line the icon up with the page edge
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final fg = filled || onPaper ? Signal.ink : Signal.text;
    return Tooltip(
      message: tooltip,
      excludeFromSemantics: true, // the label below says it once
      child: Semantics(
        button: true,
        label: tooltip,
        excludeSemantics: true,
        child: Material(
          color: filled ? Signal.signal : Colors.transparent,
          borderRadius: Corners.control,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onPressed,
            child: SizedBox(width: size, height: size, child: Align(alignment: align, child: child ?? Icon(icon, size: 22, color: fg))),
          ),
        ),
      ),
    );
  }
}

/// A word with its meaning underneath, separated by a hairline (the interlinear gloss).
class GlossWord extends StatelessWidget {
  const GlossWord({super.key, required this.word, required this.gloss, required this.style, this.glossStyle,
      this.ruleColor = Signal.rule});

  final String word;
  final String gloss;
  final TextStyle style;
  final TextStyle? glossStyle;
  final Color ruleColor;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '$word, $gloss',
      excludeSemantics: true,
      child: IntrinsicWidth(
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
          Text(word, style: style),
          Container(height: 1, color: ruleColor),
          const SizedBox(height: 6),
          Text(gloss, style: glossStyle ?? Typo.body(13, color: Signal.textMuted)),
        ]),
      ),
    );
  }
}

/// A thin bar: the share of words the learner already knows.
class KnownBar extends StatelessWidget {
  const KnownBar({super.key, required this.knownPercent, this.onPaper = true});

  final int knownPercent;
  final bool onPaper;

  @override
  Widget build(BuildContext context) => ProgressLine(
        value: knownPercent / 100,
        height: 4,
        track: onPaper ? Signal.paperRule : Signal.rule,
        color: onPaper ? Signal.ink : Signal.text,
        label: 'You know $knownPercent% of the words',
      );
}

/// Progress segments (lesson): done in signal, the rest as dark rules.
class SegmentBar extends StatelessWidget {
  const SegmentBar({super.key, required this.total, required this.done, this.height = 4});

  final int total;
  final int done;
  final double height;

  @override
  Widget build(BuildContext context) => Semantics(
        label: 'Progress',
        value: '$done of $total',
        excludeSemantics: true,
        child: Row(children: [
          for (var i = 0; i < total; i++) ...[
            if (i > 0) const SizedBox(width: 4),
            Expanded(child: Container(
              height: height,
              decoration: BoxDecoration(color: i < done ? Signal.signal : Signal.rule, borderRadius: Corners.small),
            )),
          ],
        ]),
      );
}

/// One cell of a StatStrip: label, number (+ unit) and an optional line under it.
class StatCell {
  const StatCell({required this.label, required this.value, this.unit, this.color = Signal.text, this.footer,
      this.onTap, this.key, this.semantics});

  final String label;
  final String value;
  final String? unit;
  final Color color;
  final Widget? footer;
  final VoidCallback? onTap;
  final Key? key;
  final String? semantics;
}

/// Three (or two) columns between hairlines, divided by vertical rules. Stacks when very narrow.
class StatStrip extends StatelessWidget {
  const StatStrip({super.key, required this.cells, this.big = false});

  final List<StatCell> cells;
  final bool big; // number style: big stats on Progress, the default on Today

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final narrow = constraints.maxWidth < 300;
      final children = [for (var i = 0; i < cells.length; i++) _cell(cells[i], first: i == 0, stacked: narrow)];
      return Container(
        decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: Signal.rule), bottom: BorderSide(color: Signal.rule))),
        child: narrow
            ? Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children)
            : IntrinsicHeight(child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                for (final c in children) Expanded(child: c),
              ])),
      );
    });
  }

  Widget _cell(StatCell c, {required bool first, required bool stacked}) {
    final number = Text.rich(
      TextSpan(children: [
        TextSpan(text: c.value, style: (big ? Typo.display(28, width: 88) : Typo.statNumber).copyWith(color: c.color)),
        if (c.unit != null) TextSpan(text: ' ${c.unit}', style: Typo.body(13, color: Signal.textMuted)),
      ]),
    );
    final body = Padding(
      padding: EdgeInsets.fromLTRB(first || stacked ? 0 : 16, 16, 8, 16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
        if (!big) ...[Label(c.label), const SizedBox(height: 4)],
        number,
        if (big) ...[const SizedBox(height: 4), Label(c.label)],
        if (c.footer != null) ...[const SizedBox(height: 10), c.footer!],
      ]),
    );
    return Semantics(
      key: c.key,
      button: c.onTap != null,
      label: c.semantics,
      excludeSemantics: c.semantics != null,
      child: InkWell(
        onTap: c.onTap,
        child: Container(
          decoration: BoxDecoration(
            border: first ? null : Border(
              left: stacked ? BorderSide.none : const BorderSide(color: Signal.rule),
              top: stacked ? const BorderSide(color: Signal.rule) : BorderSide.none,
            ),
          ),
          child: body,
        ),
      ),
    );
  }
}

/// A thin progress line (e.g. today's minutes, reading progress).
class ProgressLine extends StatelessWidget {
  const ProgressLine({super.key, required this.value, this.height = 3, this.track = Signal.rule,
      this.color = Signal.signal, this.label});

  final double value; // 0–1
  final double height;
  final Color track;
  final Color color;
  final String? label;

  @override
  Widget build(BuildContext context) => Semantics(
        label: label ?? 'Progress',
        value: '${(value.clamp(0, 1) * 100).round()}%',
        excludeSemantics: true,
        child: Container(
          height: height,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(color: track, borderRadius: Corners.small),
          alignment: Alignment.centerLeft,
          child: AnimatedFractionallySizedBox(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOut,
            widthFactor: value.clamp(0, 1).toDouble(),
            heightFactor: 1,
            child: ColoredBox(color: color),
          ),
        ),
      );
}

/// Hairline divider.
class Hairline extends StatelessWidget {
  const Hairline({super.key, this.color = Signal.rule});

  final Color color;

  @override
  Widget build(BuildContext context) => Container(height: 1, color: color);
}

/// A bordered chip; selected ones are filled with paper.
class OutlineChip extends StatelessWidget {
  const OutlineChip({super.key, required this.label, required this.onPressed, this.selected = false});

  final String label;
  final VoidCallback? onPressed;
  final bool selected;

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        selected: selected,
        child: Material(
          color: selected ? Signal.paper : Colors.transparent,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
              borderRadius: Corners.control, side: BorderSide(color: selected ? Signal.paper : Signal.ruleStrong)),
          child: InkWell(
            onTap: onPressed,
            child: Container(
              constraints: const BoxConstraints(minHeight: Space.minTouch),
              padding: const EdgeInsets.symmetric(horizontal: 13),
              alignment: Alignment.center,
              child: Text(label,
                  style: Typo.body(13, weight: 600, color: selected ? Signal.ink : (onPressed == null ? Signal.textMuted : Signal.text))),
            ),
          ),
        ),
      );
}
