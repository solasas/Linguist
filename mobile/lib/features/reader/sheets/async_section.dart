import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/skeleton.dart';

/// Skeleton while the AI answers, a retry button on errors, else [data].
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
        AsyncError(:final error) when !value.isLoading =>
          ErrorView(error: error, fallback: 'The explanation could not be loaded.', onRetry: onRetry),
        _ => Skeleton(lines: skeletonLines),
      };
}
