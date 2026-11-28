import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/skeleton.dart';
import '../../../design/design.dart';
import '../reader_providers.dart';

/// The English (or Telugu) line under a sentence when translations are on. Loaded only when the sentence is
/// built (scrolled into view), from explain-sentence, so a later long-press on the sentence is instant.
class SentenceTranslation extends ConsumerWidget {
  const SentenceTranslation({super.key, required this.sentence});

  final SentenceKey sentence;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
      child: switch (ref.watch(sentenceExplanationProvider(sentence))) {
        AsyncData(:final value) => Text(value.translation, style: Typo.body(14, height: 1.45, color: Signal.textMuted)),
        AsyncError() => TextButton.icon(
            onPressed: () => ref.invalidate(sentenceExplanationProvider(sentence)),
            icon: const Icon(Icons.refresh, size: 18),
            label: const Text('Translation failed — retry'),
          ),
        _ => const Skeleton(lines: 1, lineHeight: 12),
      },
    );
  }
}
