import 'package:flutter/material.dart';

import 'tokens.dart';

/// "linguist." with a signal-yellow dot.
class Wordmark extends StatelessWidget {
  const Wordmark({super.key});

  @override
  Widget build(BuildContext context) => Text.rich(
        TextSpan(children: [
          const TextSpan(text: 'linguist'),
          TextSpan(text: '.', style: Typo.wordmark.copyWith(color: Signal.signal)),
        ]),
        style: Typo.wordmark,
        semanticsLabel: 'Linguist',
      );
}

/// Small uppercase label, e.g. "TODAY'S STORIES · PICKED FOR YOUR LEVEL".
class Label extends StatelessWidget {
  const Label(this.text, {super.key, this.color = Signal.textMuted, this.textAlign});

  final String text;
  final Color color;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) =>
      Text(text.toUpperCase(), textAlign: textAlign, style: Typo.label.copyWith(color: color));
}

/// Signal-yellow button, text left and an arrow right (58 high).
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({super.key, required this.label, required this.onPressed, this.arrow = true});

  final String label;
  final VoidCallback? onPressed;
  final bool arrow;

  @override
  Widget build(BuildContext context) => FilledButton(
        onPressed: onPressed,
        child: Row(children: [
          Expanded(child: Text(label, overflow: TextOverflow.ellipsis)),
          if (arrow) const Icon(Icons.arrow_forward, size: 22),
        ]),
      );
}

/// Ink button with signal text, used on paper (54 high).
class InkButton extends StatelessWidget {
  const InkButton({super.key, required this.label, required this.onPressed, this.arrow = false, this.height = 54,
      this.center = false});

  final String label;
  final VoidCallback? onPressed;
  final bool arrow;
  final double height;
  final bool center;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    return Semantics(
      button: true,
      enabled: enabled,
      child: Material(
        color: Signal.ink,
        child: InkWell(
          onTap: onPressed,
          child: Container(
            height: height,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(mainAxisAlignment: center ? MainAxisAlignment.center : MainAxisAlignment.start, children: [
              Flexible(
                child: Text(label, overflow: TextOverflow.ellipsis,
                    style: Typo.button.copyWith(color: enabled ? Signal.signal : Signal.textMuted)),
              ),
              if (arrow) ...[
                if (!center) const Spacer() else const SizedBox(width: 10),
                Icon(Icons.arrow_forward, size: 22, color: enabled ? Signal.signal : Signal.textMuted),
              ],
            ]),
          ),
        ),
      ),
    );
  }
}

/// Square icon button with a hairline border (44 by default) and a required label for screen readers.
class SquareIconButton extends StatelessWidget {
  const SquareIconButton({super.key, required this.icon, required this.tooltip, required this.onPressed,
      this.size = 44, this.onPaper = false, this.filled = false, this.child});

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final double size;
  final bool onPaper;
  final bool filled; // signal fill
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final fg = filled || onPaper ? Signal.ink : Signal.text;
    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        label: tooltip,
        excludeSemantics: true,
        child: Material(
          color: filled ? Signal.signal : Colors.transparent,
          shape: filled
              ? const RoundedRectangleBorder()
              : RoundedRectangleBorder(side: BorderSide(color: onPaper ? Signal.textOnPaper : Signal.rule)),
          child: InkWell(
            onTap: onPressed,
            child: SizedBox(width: size, height: size, child: Center(child: child ?? Icon(icon, size: 22, color: fg))),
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

/// Twenty small segments: known words in ink (on paper), new ones in signal.
class KnownBar extends StatelessWidget {
  const KnownBar({super.key, required this.knownPercent, this.segments = 20, this.onPaper = true});

  final int knownPercent;
  final int segments;
  final bool onPaper;

  @override
  Widget build(BuildContext context) {
    final known = (knownPercent.clamp(0, 100) * segments / 100).round();
    return Semantics(
      label: 'You know $knownPercent% of the words',
      value: '$knownPercent%',
      excludeSemantics: true,
      child: Row(children: [
        for (var i = 0; i < segments; i++) ...[
          if (i > 0) const SizedBox(width: 2),
          Expanded(
            child: Container(height: 6, color: i < known ? (onPaper ? Signal.ink : Signal.text) : Signal.signal),
          ),
        ],
      ]),
    );
  }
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
            Expanded(child: Container(height: height, color: i < done ? Signal.signal : Signal.rule)),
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
        TextSpan(text: c.value, style: (big ? Typo.display(44, weight: 800, width: 74) : Typo.statNumber).copyWith(color: c.color)),
        if (c.unit != null) TextSpan(text: ' ${c.unit}', style: Typo.display(big ? 20 : 18, color: Signal.textMuted)),
      ]),
    );
    final body = Padding(
      padding: EdgeInsets.fromLTRB(first || stacked ? 0 : 16, 16, 8, 16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
        if (!big) ...[Label(c.label), const SizedBox(height: 8)],
        number,
        if (big) ...[const SizedBox(height: 4), Text(c.label, style: Typo.body(14, color: Signal.textMuted))],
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
  const ProgressLine({super.key, required this.value, this.height = 3, this.track = Signal.rule, this.label});

  final double value; // 0–1
  final double height;
  final Color track;
  final String? label;

  @override
  Widget build(BuildContext context) => Semantics(
        label: label ?? 'Progress',
        value: '${(value.clamp(0, 1) * 100).round()}%',
        excludeSemantics: true,
        child: Container(
          height: height,
          color: track,
          alignment: Alignment.centerLeft,
          child: AnimatedFractionallySizedBox(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOut,
            widthFactor: value.clamp(0, 1).toDouble(),
            heightFactor: 1,
            child: const ColoredBox(color: Signal.signal),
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

/// A bordered chip (40 high).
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
          color: selected ? Signal.signal : Colors.transparent,
          shape: RoundedRectangleBorder(side: BorderSide(color: selected ? Signal.signal : Signal.ruleStrong)),
          child: InkWell(
            onTap: onPressed,
            child: Container(
              constraints: const BoxConstraints(minHeight: Space.minTouch),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              alignment: Alignment.center,
              child: Text(label,
                  style: Typo.body(13, weight: 600, color: selected ? Signal.ink : (onPressed == null ? Signal.textMuted : Signal.text))),
            ),
          ),
        ),
      );
}
