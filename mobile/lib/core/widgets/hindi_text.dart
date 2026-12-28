import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../design/tokens.dart';
import '../../features/reader/reader_settings.dart';
import '../romanize.dart';

/// The first letter, also after an opening quote or bracket (but not after a number).
final _firstLetter = RegExp(r'''^[\s'"‘“(\[]*[a-z]''');

extension HindiDisplay on WidgetRef {
  /// [text] as the learner wants to see it: any Hindi in it in English letters unless they chose the script.
  /// For display only; what is spoken, saved or sent stays in the original.
  /// [sentence]: starts with a capital (headlines and sentences, not single words).
  String shown(String text, {bool sentence = false}) {
    if (watch(readerSettingsProvider.select((s) => s.hindiScript)) == HindiScript.hindi || !hasDevanagari(text)) {
      return text;
    }
    final latin = romanize(text);
    return sentence ? latin.replaceFirstMapped(_firstLetter, (m) => m[0]!.toUpperCase()) : latin;
  }
}

/// A [Text] that may contain Hindi (see [HindiDisplay.shown]). Other languages are shown as they are.
class HindiText extends ConsumerWidget {
  const HindiText(this.text, {super.key, required this.style, this.maxLines, this.overflow, this.sentence = false});

  final String text;
  final TextStyle style;
  final int? maxLines;
  final TextOverflow? overflow;
  final bool sentence; // start with a capital

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final shown = ref.shown(text, sentence: sentence);
    return Text(shown, style: style.fitting(shown), maxLines: maxLines, overflow: overflow);
  }
}

/// The Hindi script under its English letters, for learners who chose "Both". Otherwise takes no space.
class ScriptLine extends ConsumerWidget {
  const ScriptLine(this.text, {super.key, required this.style, this.padding = const EdgeInsets.only(top: 4)});

  final String text;
  final TextStyle style;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final both = ref.watch(readerSettingsProvider.select((s) => s.hindiScript)) == HindiScript.both;
    if (!both || !hasDevanagari(text)) return const SizedBox.shrink();
    return Padding(padding: padding, child: Text(text, style: style));
  }
}
