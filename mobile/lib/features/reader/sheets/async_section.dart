import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../design/design.dart';

/// Skeleton while the AI answers, a retry button on errors, else [data]. Styled for the ink sheets.
class AsyncSection<T> extends StatelessWidget {
  const AsyncSection({
    super.key,
    required this.value,
    required this.onRetry,
    required this.data,
    this.skeletonLines = 5,
  });

  final AsyncValue<T> value;
  final VoidCallback onRetry;
  final Widget Function(T value) data;
  final int skeletonLines;

  @override
  Widget build(BuildContext context) => switch (value) {
        AsyncData(:final value) => data(value),
        AsyncError(:final error) when !value.isLoading => Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(friendlyMessage(error, fallback: 'The explanation could not be loaded.'),
                  key: const Key('error-message'), style: Typo.body.copyWith(color: Palette.onInk)),
              const SizedBox(height: 12),
              OnInkOutlineButton(label: 'Retry', onPressed: onRetry),
            ]),
          ),
        _ => Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Skeleton(lines: skeletonLines, color: Palette.inkRaised),
          ),
      };
}
