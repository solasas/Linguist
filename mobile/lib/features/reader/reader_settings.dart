import 'package:flutter_riverpod/flutter_riverpod.dart';

const textScales = {'Small': 0.9, 'Medium': 1.0, 'Large': 1.2, 'Extra large': 1.4};
const speechSpeeds = [0.75, 1.0];

/// Reader preferences for this session.
class ReaderSettings {
  const ReaderSettings({this.textScale = 1.0, this.showTranslations = false, this.speed = 1.0,
      this.showRomanization = true});

  final double textScale;
  final bool showTranslations;
  final double speed; // 1.0 = normal speech rate
  final bool showRomanization; // Hindi in English letters, everywhere in the app

  ReaderSettings copyWith({double? textScale, bool? showTranslations, double? speed, bool? showRomanization}) =>
      ReaderSettings(
        textScale: textScale ?? this.textScale,
        showTranslations: showTranslations ?? this.showTranslations,
        speed: speed ?? this.speed,
        showRomanization: showRomanization ?? this.showRomanization,
      );
}

class ReaderSettingsController extends Notifier<ReaderSettings> {
  @override
  ReaderSettings build() => const ReaderSettings();

  void setTextScale(double scale) => state = state.copyWith(textScale: scale);
  void setShowTranslations(bool show) => state = state.copyWith(showTranslations: show);
  void setShowRomanization(bool show) => state = state.copyWith(showRomanization: show);
  void setSpeed(double speed) => state = state.copyWith(speed: speed);
}

final readerSettingsProvider =
    NotifierProvider<ReaderSettingsController, ReaderSettings>(ReaderSettingsController.new);
