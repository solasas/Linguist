import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/reader/reader_settings.dart';
import '../romanize.dart';

/// [text] in English letters under Hindi text. Takes no space for other languages or when switched off in "Aa".
class Romanized extends ConsumerWidget {
  const Romanized(this.text, {super.key, required this.style, this.padding = const EdgeInsets.only(top: 4)});

  final String text;
  final TextStyle style;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!hasDevanagari(text) || !ref.watch(readerSettingsProvider.select((s) => s.showRomanization))) {
      return const SizedBox.shrink();
    }
    return Padding(padding: padding, child: Text(romanize(text), style: style));
  }
}
