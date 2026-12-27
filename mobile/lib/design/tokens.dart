
import 'package:flutter/material.dart';

/// "Linguist · Signal" design tokens (v3.0). Three colours: ink, paper and signal yellow. Yellow marks what the
/// learner acts on or must notice. Square corners everywhere; hairlines instead of shadows.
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
  static const navHeight = 84.0;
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

  static final heroGloss = display(92, weight: 800, width: 72, height: 0.9, spacing: -1);
  static final streakNumber = display(120, weight: 800, width: 68, height: 0.82, spacing: -3, color: Signal.signal);
  static final cardWord = display(50, spacing: -1);
  static final greeting = display(40, height: 1.0);
  static final sheetWord = display(36);
  static final question = display(34, height: 1.02);
  static final articleTitle = display(32, height: 1.02);
  static final leadHeadline = display(31, height: 1.02);
  static final statNumber = display(30);
  static final sectionTitle = display(22);
  static final rowHeadline = display(19, height: 1.1);
  static final wordmark = display(20, weight: 800, width: 100);

  static final articleBody = body(18, height: 1.7, color: Signal.textSoft);
  static final bodyText = body(16, height: 1.5);
  static final small = body(13, height: 1.5);
  static final meta = body(12, color: Signal.textMuted);
  static final label = body(11, weight: 600, spacing: 1.2, color: Signal.textMuted);
  static final button = body(16, weight: 700);
  static final nav = body(11, weight: 600);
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
