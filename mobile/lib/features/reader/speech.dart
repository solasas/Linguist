import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tts/flutter_tts.dart';

/// Text to speech; overridden with a fake in tests.
abstract class Speech {
  /// Speaks [text] in [language] (BCP 47, e.g. "de") at [speed] (1.0 = normal); completes when done or stopped.
  Future<void> speak(String text, {required String language, required double speed});
  Future<void> stop();
}

/// BCP 47 article language → TTS voice locale.
const ttsLocales = {'de': 'de-DE', 'fr': 'fr-FR', 'hi': 'hi-IN'};

String ttsLocale(String language) => ttsLocales[language] ?? language;

/// flutter_tts's "normal" rate differs per platform (iOS 0.5, Android and others 1.0).
double ttsRate(double speed, {TargetPlatform? platform}) {
  final normal = (platform ?? defaultTargetPlatform) == TargetPlatform.iOS ? 0.5 : 1.0;
  return normal * speed;
}

class FlutterTtsSpeech implements Speech {
  FlutterTtsSpeech() : _tts = FlutterTts() {
    _tts.awaitSpeakCompletion(true);
  }

  final FlutterTts _tts;

  @override
  Future<void> speak(String text, {required String language, required double speed}) async {
    await _tts.setLanguage(ttsLocale(language));
    await _tts.setSpeechRate(ttsRate(speed));
    await _tts.speak(text);
  }

  @override
  Future<void> stop() async {
    await _tts.stop();
  }
}

final speechProvider = Provider<Speech>((ref) {
  final speech = FlutterTtsSpeech();
  ref.onDispose(speech.stop);
  return speech;
});
