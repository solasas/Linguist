import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../design/design.dart';

/// Skeleton while the AI answers, a retry button on errors, else [data]. Styled for paper sheets.
class AsyncSection<T> extends StatelessWidget {
  const AsyncSection({super.key, required this.value, required this.onRetry, required this.data, this.skeletonLines = 5});

  final AsyncValue<T> value;
  final VoidCallback onRetry;
  final Widget Function(T value) data;
  final int skeletonLines;

  @override
  Widget build(BuildContext context) => switch (value) {
        AsyncData(:final value) => data(value),
        AsyncError(:final error) when !value.isLoading => Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(friendlyMessage(error, fallback: 'The explanation could not be loaded.'),
                  key: const Key('error-message'), style: Typo.body(16, color: Signal.textOnPaper)),
              const SizedBox(height: 14),
              InkButton(label: 'Retry', onPressed: onRetry, center: true),
            ]),
          ),
        _ => Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Skeleton(lines: skeletonLines, color: Signal.paperRule),
          ),
      };
}
