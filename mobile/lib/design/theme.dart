import 'package:flutter/material.dart';

import 'tokens.dart';

/// Ink background, paper sheets, signal accents, square corners everywhere and no splash.
ThemeData signalTheme() {
  const square = RoundedRectangleBorder();
  final base = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    fontFamily: Fonts.body,
    scaffoldBackgroundColor: Signal.ink,
    splashFactory: NoSplash.splashFactory,
    colorScheme: const ColorScheme.dark(
      primary: Signal.signal,
      onPrimary: Signal.ink,
      secondary: Signal.signal,
      onSecondary: Signal.ink,
      surface: Signal.ink,
      onSurface: Signal.text,
      onSurfaceVariant: Signal.textMuted,
      error: Signal.error,
      onError: Signal.ink,
      outline: Signal.ruleStrong,
      outlineVariant: Signal.rule,
    ),
  );
  return base.copyWith(
    textTheme: base.textTheme.apply(bodyColor: Signal.text, displayColor: Signal.text, fontFamily: Fonts.body),
    dividerTheme: const DividerThemeData(color: Signal.rule, thickness: 1, space: 1),
    appBarTheme: AppBarTheme(
      backgroundColor: Signal.ink,
      foregroundColor: Signal.text,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleTextStyle: Typo.sectionTitle,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: Signal.signal,
        foregroundColor: Signal.ink,
        disabledBackgroundColor: Signal.rule,
        disabledForegroundColor: Signal.textMuted,
        minimumSize: const Size.fromHeight(58),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        shape: square,
        textStyle: Typo.button,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: Signal.text,
        minimumSize: const Size.fromHeight(52),
        side: const BorderSide(color: Signal.ruleStrong),
        shape: square,
        textStyle: Typo.body(16, weight: 600),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: Signal.text, shape: square, textStyle: Typo.body(14, weight: 600)),
    ),
    iconButtonTheme: IconButtonThemeData(style: IconButton.styleFrom(shape: square, foregroundColor: Signal.text)),
    inputDecorationTheme: InputDecorationTheme(
      filled: false,
      hintStyle: Typo.body(16, color: Signal.textMuted),
      labelStyle: Typo.body(14, color: Signal.textMuted),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: const OutlineInputBorder(borderRadius: BorderRadius.zero, borderSide: BorderSide(color: Signal.ruleStrong)),
      enabledBorder:
          const OutlineInputBorder(borderRadius: BorderRadius.zero, borderSide: BorderSide(color: Signal.ruleStrong)),
      focusedBorder:
          const OutlineInputBorder(borderRadius: BorderRadius.zero, borderSide: BorderSide(color: Signal.signal, width: 2)),
      errorBorder: const OutlineInputBorder(borderRadius: BorderRadius.zero, borderSide: BorderSide(color: Signal.error)),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: Signal.paper,
      modalBackgroundColor: Signal.paper,
      shape: square,
      showDragHandle: false,
      elevation: 0,
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: Signal.paper,
      contentTextStyle: Typo.body(14, color: Signal.textOnPaper),
      behavior: SnackBarBehavior.floating,
      shape: square,
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: SegmentedButton.styleFrom(
        shape: square,
        side: const BorderSide(color: Signal.ruleStrong),
        selectedBackgroundColor: Signal.signal,
        selectedForegroundColor: Signal.ink,
        foregroundColor: Signal.text,
      ),
    ),
    dialogTheme: const DialogThemeData(backgroundColor: Signal.inkRaised, shape: square),
    progressIndicatorTheme: const ProgressIndicatorThemeData(color: Signal.signal, linearTrackColor: Signal.rule),
    textSelectionTheme: const TextSelectionThemeData(cursorColor: Signal.signal, selectionHandleColor: Signal.signal),
    tooltipTheme: const TooltipThemeData(decoration: BoxDecoration(color: Signal.paper)),
  );
}
