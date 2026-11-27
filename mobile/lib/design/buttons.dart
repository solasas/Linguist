import 'package:flutter/material.dart';

import 'tokens.dart';

/// Primary ink pill (56 high).
class InkButton extends StatelessWidget {
  const InkButton({super.key, required this.label, required this.onPressed, this.icon, this.trailingArrow = false});

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool trailingArrow;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        if (icon != null) ...[Icon(icon, size: 20), const SizedBox(width: 10)],
        Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
        if (trailingArrow) ...[const SizedBox(width: 12), const Icon(Icons.arrow_forward, size: 20)],
      ]),
    );
  }
}

/// Highlighter call to action (on ink surfaces, or the "Good" grade).
class HighlighterButton extends StatelessWidget {
  const HighlighterButton({super.key, required this.label, required this.onPressed, this.height = 48, this.icon});

  final String label;
  final VoidCallback? onPressed;
  final double height;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    return Opacity(
      opacity: enabled ? 1 : 0.5,
      child: Material(
        color: Colors.transparent,
        child: Ink(
          height: height,
          decoration: BoxDecoration(gradient: Palette.highlighter, borderRadius: BorderRadius.circular(height / 2)),
          child: InkWell(
            borderRadius: BorderRadius.circular(height / 2),
            onTap: onPressed,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                if (icon != null) ...[Icon(icon, size: 20, color: Palette.ink), const SizedBox(width: 8)],
                Flexible(
                  child: Text(label, overflow: TextOverflow.ellipsis,
                      style: Typo.button.copyWith(fontWeight: FontWeight.w700, color: Palette.ink)),
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}

/// Outline pill on ink surfaces.
class OnInkOutlineButton extends StatelessWidget {
  const OnInkOutlineButton({super.key, required this.label, required this.onPressed, this.height = 48, this.color = Palette.onInk});

  final String label;
  final VoidCallback? onPressed;
  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: color,
        minimumSize: Size(0, height),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        side: BorderSide(color: color == Palette.onInk ? Palette.borderOnInk : color),
      ),
      child: Text(label, overflow: TextOverflow.ellipsis),
    );
  }
}

/// Round icon button (reader toolbar, word card speaker). [filled] = ink background.
class RoundIconButton extends StatelessWidget {
  const RoundIconButton({
    super.key,
    required this.tooltip,
    required this.onPressed,
    this.icon,
    this.label,
    this.filled = false,
    this.onInk = false,
    this.size = 46,
  });

  final String tooltip;
  final VoidCallback? onPressed;
  final IconData? icon;
  final String? label;
  final bool filled;
  final bool onInk;
  final double size;

  @override
  Widget build(BuildContext context) {
    final fg = filled ? Palette.onInk : (onInk ? Palette.onInk : Palette.ink);
    final border = onInk ? Palette.borderOnInk : Palette.ink;
    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        label: tooltip,
        child: Material(
          color: filled ? Palette.ink : Colors.transparent,
          shape: CircleBorder(side: BorderSide(color: filled ? Palette.ink : border)),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onPressed,
            child: SizedBox(
              width: size,
              height: size,
              child: Center(
                child: label != null
                    ? Text(label!, style: label == 'Aa'
                        ? TextStyle(fontFamily: Fonts.display, fontSize: 22, color: fg)
                        : Typo.kicker.copyWith(color: fg, fontSize: 12))
                    : Icon(icon, size: 22, color: fg),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
