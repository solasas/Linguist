import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/skeleton.dart';
import '../reader_providers.dart';

/// Translation under a sentence in translation mode. Loaded only when the sentence is built (scrolled into
/// view), from explain-sentence, so a later long-press on the sentence is instant.
class SentenceTranslation extends ConsumerWidget {
  const SentenceTranslation({super.key, required this.sentence});

  final SentenceKey sentence;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final style = theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant);
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 2, 4, 0),
      child: switch (ref.watch(sentenceExplanationProvider(sentence))) {
        AsyncData(:final value) => Text(value.translation, style: style),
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
