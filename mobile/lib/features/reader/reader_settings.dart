import 'package:flutter_riverpod/flutter_riverpod.dart';

const textScales = {'Small': 0.9, 'Medium': 1.0, 'Large': 1.2, 'Extra large': 1.4};
const speechSpeeds = [0.75, 1.0];

/// How Hindi is written across the app.
enum HindiScript {
  english('English letters'), // kisaan
  both('Both'), // kisaan, with किसान under it
  hindi('Hindi script'); // किसान

  const HindiScript(this.label);
  final String label;
}

/// Reader preferences for this session.
class ReaderSettings {
  const ReaderSettings({this.textScale = 1.0, this.showTranslations = false, this.speed = 1.0,
      this.hindiScript = HindiScript.english, this.easier = true});

  final double textScale;
  final bool showTranslations;
  final double speed; // 1.0 = normal speech rate
  final HindiScript hindiScript;
  final bool easier; // hard sentences rewritten with words the learner knows

  ReaderSettings copyWith({double? textScale, bool? showTranslations, double? speed, HindiScript? hindiScript, bool? easier}) =>
      ReaderSettings(
        textScale: textScale ?? this.textScale,
        showTranslations: showTranslations ?? this.showTranslations,
        speed: speed ?? this.speed,
        hindiScript: hindiScript ?? this.hindiScript,
        easier: easier ?? this.easier,
      );
}

class ReaderSettingsController extends Notifier<ReaderSettings> {
  @override
  ReaderSettings build() => const ReaderSettings();

  void setTextScale(double scale) => state = state.copyWith(textScale: scale);
  void setShowTranslations(bool show) => state = state.copyWith(showTranslations: show);
  void setEasier(bool easier) => state = state.copyWith(easier: easier);
  void setHindiScript(HindiScript script) => state = state.copyWith(hindiScript: script);
  void setSpeed(double speed) => state = state.copyWith(speed: speed);
}

final readerSettingsProvider =
    NotifierProvider<ReaderSettingsController, ReaderSettings>(ReaderSettingsController.new);
