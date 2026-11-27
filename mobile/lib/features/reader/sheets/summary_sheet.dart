import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../api/export.dart';
import '../../../design/design.dart';
import '../reader_providers.dart';
import 'async_section.dart';
import 'labeled_text.dart';

class SummarySheet extends ConsumerWidget {
  const SummarySheet({super.key, required this.articleId});

  final int articleId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text.rich(
          const TextSpan(children: [
            TextSpan(text: 'In '),
            TextSpan(text: 'brief.', style: TextStyle(fontStyle: FontStyle.italic)),
          ]),
          style: Typo.headlineM.copyWith(color: Palette.onInk),
          semanticsLabel: 'Summary',
        ),
        AsyncSection<ArticleSummary>(
          value: ref.watch(summaryProvider(articleId)),
          onRetry: () => ref.invalidate(summaryProvider(articleId)),
          skeletonLines: 8,
          data: (s) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LabeledText(label: 'In short', text: s.summary),
              LabeledText(label: 'Simplified', text: s.simplifiedVersion),
            ],
          ),
        ),
      ],
    );
  }
}
