import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ReviewNowButton extends StatelessWidget {
  const ReviewNowButton({super.key, required this.dueCount});

  final int dueCount;

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      key: const Key('review-now'),
      onPressed: dueCount == 0 ? null : () => context.push('/review'),
      icon: const Icon(Icons.style),
      label: Text(dueCount == 0 ? 'Nothing due — well done' : 'Review now ($dueCount due)'),
    );
  }
}
