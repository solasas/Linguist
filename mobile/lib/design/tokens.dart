
import 'package:flutter/material.dart';

/// "Linguist · Signal" design tokens (v3.0). Three colours: ink, paper and signal yellow. Yellow marks what the
/// learner acts on; everything else stays ink and paper. Small rounded corners; hairlines instead of shadows.
abstract final class Signal {
  static const ink = Color(0xFF141414); // background
  static const inkRaised = Color(0xFF1B1B1B); // correction card
  static const inkBubble = Color(0xFF1F1F1F); // tutor bubble
  static const rule = Color(0xFF2C2C2C); // hairlines on ink
  static const ruleStrong = Color(0xFF3A3A3A); // outline buttons, letter boxes
  static const paper = Color(0xFFF1EEE6); // sheets, lead card, index card
  static const paperRule = Color(0xFFD3CEC3); // hairlines on paper
  static const text = Color(0xFFF1EEE6); // text on ink
  static const textSoft = Color(0xFFDAD6CD); // article body on ink
  static const textMuted = Color(0xFF8F8B83); // labels, meta on ink
  static const textOnPaper = Color(0xFF141414);
  static const textOnPaperSoft = Color(0xFF3B3833);
  static const textOnPaperMuted = Color(0xFF5E5A52);
  static const signal = Color(0xFFFFCC00); // never as text on paper
  static const success = Color(0xFF4CC38A);
  static const error = Color(0xFFFF6B5E);
  static const indexCardRedLine = Color(0xFFE8857A);
  static const indexCardBlueLine = Color(0xFFD9E1EA);
  static const backCard = Color(0xFF2A2925); // the card behind the index card
  static const future = Color(0xFF222222); // future day in the week strip
  static const emptyBar = Color(0xFF333333); // empty bar / bubble translation rule
}

abstract final class Space {
  static const screen = 22.0;
  static const rowY = 14.0;
  static const minTouch = 44.0;
  static const navHeight = 52.0;
}

/// Corner radii: small marks, controls (buttons, fields, chips), and surfaces (cards, bubbles, sheets).
abstract final class Corners {
  static const small = BorderRadius.all(Radius.circular(6));
  static const control = BorderRadius.all(Radius.circular(10));
  static const card = BorderRadius.all(Radius.circular(14));
  static const sheet = BorderRadius.vertical(top: Radius.circular(18));
}

abstract final class Fonts {
  static const display = 'Archivo';
  static const body = 'Inter';
}

/// Type styles from the design (sizes at the 390-wide artboard).
abstract final class Typo {
  /// Archivo with its width axis (62–125); the design uses ~72–78 for a condensed, newsy look.
  static TextStyle display(double size, {int weight = 700, double width = 78, double? height, double spacing = 0,
      Color color = Signal.text}) {
    return TextStyle(
      fontFamily: Fonts.display,
      fontSize: size,
      fontWeight: _weight(weight),
      fontVariations: [FontVariation('wght', weight.toDouble()), FontVariation('wdth', width)],
      height: height,
      letterSpacing: spacing,
      color: color,
    );
  }

  static TextStyle body(double size, {int weight = 400, double? height, Color color = Signal.text, double spacing = 0}) {
    return TextStyle(
      fontFamily: Fonts.body,
      fontSize: size,
      fontWeight: _weight(weight),
      fontVariations: [FontVariation('wght', weight.toDouble())],
      height: height,
      letterSpacing: spacing,
      color: color,
    );
  }

  static FontWeight _weight(int w) => FontWeight.values[((w ~/ 100) - 1).clamp(0, 8)];

  static final heroGloss = display(64, width: 84, height: 1.05, spacing: -1.2);
  static final streakNumber = display(64, weight: 700, width: 80, height: 1.0, spacing: -1.5);
  static final cardWord = display(42, width: 84, spacing: -0.8);
  static final greeting = display(28, width: 88, height: 1.15, spacing: -0.3);
  static final sheetWord = display(32, width: 84);
  static final question = display(27, width: 86, height: 1.15, spacing: -0.2);
  static final articleTitle = display(29, width: 84, height: 1.12, spacing: -0.2);
  static final leadHeadline = display(25, width: 86, height: 1.15, spacing: -0.2);
  static final statNumber = display(22, width: 88);
  static final sectionTitle = display(20, width: 88);
  static final rowHeadline = display(17, weight: 600, width: 92, height: 1.25);
  static final wordmark = display(20, weight: 800, width: 100);

  static final articleBody = body(18, height: 1.7, color: Signal.textSoft);
  static final bodyText = body(16, height: 1.5);
  static final small = body(13, height: 1.5);
  static final meta = body(12, color: Signal.textMuted);
  static final label = body(13, weight: 500, color: Signal.textMuted);
  static final button = body(16, weight: 600);
  static final nav = body(11, weight: 500);
}

/// Hindi and Telugu letters carry marks above and below the line and must stay joined, so the design's tight
/// headings would clip or split them.
final _indicScript = RegExp(r'[\u0900-\u097F\u0C00-\u0C7F]');

extension FitScript on TextStyle {
  /// This style for [text]: unchanged for Latin text, roomier lines and no letter spacing for Indian scripts.
  TextStyle fitting(String text) => _indicScript.hasMatch(text)
      ? copyWith(height: (height ?? 1.0) < 1.35 ? 1.35 : height, letterSpacing: 0)
      : this;
}
