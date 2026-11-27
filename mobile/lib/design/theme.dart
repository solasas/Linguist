import 'package:flutter/material.dart';

import 'tokens.dart';

/// One light "paper" theme (the design is single-theme: paper screens with ink surfaces).
ThemeData dailyEditionTheme() {
  final scheme = ColorScheme.fromSeed(seedColor: Palette.ink, brightness: Brightness.light).copyWith(
    primary: Palette.ink,
    onPrimary: Palette.onInk,
    secondary: Palette.vermilion,
    onSecondary: Colors.white,
    error: Palette.vermilionText,
    surface: Palette.paper,
    onSurface: Palette.ink,
    onSurfaceVariant: Palette.inkMuted,
    surfaceContainerLowest: Palette.paperRaised,
    surfaceContainerLow: Palette.paperRaised,
    surfaceContainer: Palette.paperRaised,
    surfaceContainerHigh: Palette.paperSunken,
    surfaceContainerHighest: Palette.paperSunken,
    outline: Palette.ink,
    outlineVariant: Palette.rule,
    primaryContainer: Palette.highlightA,
    onPrimaryContainer: Palette.ink,
    secondaryContainer: Palette.paperSunken,
    onSecondaryContainer: Palette.ink,
    tertiaryContainer: Palette.highlightB,
    onTertiaryContainer: Palette.ink,
    errorContainer: Palette.vermilionTint,
  );
  final base = ThemeData(useMaterial3: true, colorScheme: scheme, fontFamily: Fonts.ui, scaffoldBackgroundColor: Palette.paper);
  return base.copyWith(
    textTheme: base.textTheme.apply(bodyColor: Palette.ink, displayColor: Palette.ink).copyWith(
          headlineMedium: Typo.headlineM,
          headlineSmall: Typo.headlineS,
          titleLarge: Typo.headlineS.copyWith(fontSize: 26),
          titleMedium: Typo.body.copyWith(color: Palette.ink, fontWeight: FontWeight.w600, fontSize: 16),
          bodyLarge: Typo.body.copyWith(color: Palette.ink, fontSize: 16),
          bodyMedium: Typo.body,
          bodySmall: Typo.bodySmall,
          labelLarge: Typo.kicker,
        ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Palette.paper,
      foregroundColor: Palette.ink,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(fontFamily: Fonts.display, fontSize: 30, color: Palette.ink, height: 1),
    ),
    dividerTheme: const DividerThemeData(color: Palette.rule, thickness: 1, space: 1),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: Palette.ink,
        foregroundColor: Palette.onInk,
        disabledBackgroundColor: Palette.rule,
        disabledForegroundColor: Palette.inkMuted,
        minimumSize: const Size(64, Space.buttonHeight),
        textStyle: Typo.button,
        shape: const StadiumBorder(),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: Palette.ink,
        minimumSize: const Size(64, 54),
        side: const BorderSide(color: Palette.ink),
        textStyle: Typo.button,
        shape: const StadiumBorder(),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: Palette.ink, textStyle: Typo.button.copyWith(fontSize: 15)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Palette.paperRaised,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      labelStyle: Typo.body.copyWith(color: Palette.inkMuted),
      hintStyle: Typo.body.copyWith(color: Palette.inkMuted, fontSize: 16),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(Radii.input), borderSide: const BorderSide(color: Palette.ink)),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(Radii.input), borderSide: const BorderSide(color: Palette.ink)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(Radii.input), borderSide: const BorderSide(color: Palette.ink, width: 2)),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: Palette.paper,
      selectedColor: Palette.highlightB,
      side: const BorderSide(color: Palette.ink),
      shape: const StadiumBorder(),
      labelStyle: Typo.body.copyWith(color: Palette.ink, fontSize: 15),
      checkmarkColor: Palette.ink,
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: Palette.ink,
      contentTextStyle: Typo.body.copyWith(color: Palette.onInk),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: Palette.ink,
      modalBackgroundColor: Palette.ink,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(Radii.cardLarge))),
      dragHandleColor: Palette.borderOnInk,
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(color: Palette.ink, linearTrackColor: Palette.rule),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? Palette.ink : Palette.paper),
        foregroundColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? Palette.onInk : Palette.ink),
        side: const WidgetStatePropertyAll(BorderSide(color: Palette.ink)),
        textStyle: WidgetStatePropertyAll(Typo.body.copyWith(fontWeight: FontWeight.w600)),
      ),
    ),
    radioTheme: RadioThemeData(fillColor: WidgetStateProperty.all(Palette.ink)),
  );
}
