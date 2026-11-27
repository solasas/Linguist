import 'package:flutter/material.dart';

/// "Linguist · Daily Edition" design tokens (exported design properties, v2.0).
/// Paper and ink like a newspaper; a yellow-to-lime highlighter is the signature.
abstract final class Palette {
  static const paper = Color(0xFFF3EEE4); // main background
  static const paperRaised = Color(0xFFFBF8F1); // input bar, editor's note, clippings
  static const paperSunken = Color(0xFFE9E2D4); // example block on flashcards
  static const ink = Color(0xFF121212); // primary text, dark surfaces, primary buttons, nav
  static const inkBody = Color(0xFF3D3A34); // secondary body text on paper
  static const inkMuted = Color(0xFF5E5A52); // meta text, captions on paper
  static const inkRaised = Color(0xFF3A3833); // empty segments and tracks on ink
  static const onInk = Color(0xFFF3EEE4); // text on ink
  static const onInkMuted = Color(0xFFB9B3A6); // muted text, inactive nav icons on ink
  static const borderOnInk = Color(0xFF5A564E); // outline buttons on ink
  static const rule = Color(0xFFD8D1C3); // hairline dividers
  static const ruleStrong = Color(0xFF121212); // newspaper rules under section labels
  static const vermilion = Color(0xFFE8452C); // brand accent fills
  static const vermilionText = Color(0xFFC7361C); // accent text on paper (kickers, der/die/das, numbers)
  static const vermilionDeep = Color(0xFF9E2A15); // small labels on vermilion tint
  static const vermilionTint = Color(0xFFF8DED6); // wrong-answer background
  static const coralOnInk = Color(0xFFFF8A6E); // accent text on ink
  static const flame = Color(0xFFFF6B4A); // streak flame
  static const highlightA = Color(0xFFFFE45C); // highlighter start
  static const highlightB = Color(0xFFD4F75B); // highlighter end; solid accent on ink
  static const highlightSoft = Color(0xFFEAF2A0); // low-activity day
  static const empty = Color(0xFFE7E1D3); // no-activity day

  /// The signature gradient (100°).
  static const highlighter = LinearGradient(
    begin: Alignment(-0.98, -0.17),
    end: Alignment(0.98, 0.17),
    colors: [highlightA, highlightB],
  );

  /// Uneven corners, like a real highlighter stroke.
  static const markerRadius = BorderRadius.only(
    topLeft: Radius.circular(4),
    topRight: Radius.circular(12),
    bottomRight: Radius.circular(6),
    bottomLeft: Radius.circular(14),
  );
}

abstract final class Space {
  static const screenX = 22.0;
  static const screenTop = 54.0;
  static const stack = 14.0;
  static const section = 16.0;
  static const rowY = 13.0;
  static const navHeight = 66.0;
  static const navInset = 16.0;
  static const navBottom = 22.0;
  static const buttonHeight = 56.0;
  static const minTouch = 44.0;

  /// Bottom padding for scrolling content under the floating nav.
  static const underNav = navHeight + navBottom + 24;
}

abstract final class Radii {
  static const chip = 999.0;
  static const buttonPill = 28.0;
  static const navPill = 33.0;
  static const card = 24.0;
  static const cardLarge = 30.0;
  static const flashcard = 28.0;
  static const input = 24.0;
}

abstract final class Fonts {
  static const display = 'InstrumentSerif';
  static const reading = 'Newsreader';
  static const ui = 'InterTight';
  static const label = 'JetBrainsMono';
}

/// Type styles from the design. Sizes are logical px at the 390-wide frame.
abstract final class Typo {
  static const wordmark = TextStyle(fontFamily: Fonts.display, fontSize: 84, height: 0.9, letterSpacing: -2.5, color: Palette.ink);
  static const heroNumeral = TextStyle(fontFamily: Fonts.display, fontSize: 156, height: 0.78, letterSpacing: -6);
  static const statNumeral = TextStyle(fontFamily: Fonts.display, fontSize: 104, height: 0.8, letterSpacing: -4, color: Palette.ink);
  static const screenTitle = TextStyle(fontFamily: Fonts.display, fontSize: 64, height: 0.92, letterSpacing: -1.5, color: Palette.ink);
  static const headlineL = TextStyle(fontFamily: Fonts.display, fontSize: 46, height: 0.98, letterSpacing: -1, color: Palette.ink);
  static const headlineM = TextStyle(fontFamily: Fonts.display, fontSize: 38, height: 1.0, letterSpacing: -0.6, color: Palette.ink);
  static const headlineS = TextStyle(fontFamily: Fonts.display, fontSize: 28, height: 1.05, color: Palette.ink);
  static const listWord = TextStyle(fontFamily: Fonts.display, fontSize: 25, height: 1.05, color: Palette.ink);
  static const articleBody = TextStyle(fontFamily: Fonts.reading, fontSize: 19, height: 1.6, color: Palette.ink);
  static const tutorBody = TextStyle(fontFamily: Fonts.reading, fontSize: 20, height: 1.4, color: Palette.ink);
  static const body = TextStyle(fontFamily: Fonts.ui, fontSize: 15, height: 1.5, color: Palette.inkBody);
  static const bodySmall = TextStyle(fontFamily: Fonts.ui, fontSize: 13, height: 1.45, color: Palette.inkMuted);
  static const button = TextStyle(fontFamily: Fonts.ui, fontSize: 16, fontWeight: FontWeight.w600);
  static const kicker = TextStyle(fontFamily: Fonts.label, fontSize: 11, fontWeight: FontWeight.w600, letterSpacing: 1, color: Palette.ink);
  static const micro = TextStyle(fontFamily: Fonts.label, fontSize: 10, fontWeight: FontWeight.w600, letterSpacing: 1, color: Palette.inkMuted);
}
