import 'package:flutter/material.dart';

enum OptionState { idle, correct, wrong, dimmed }

/// One answer option; after checking it turns green (correct) or red (the learner's wrong choice).
class OptionTile extends StatelessWidget {
  const OptionTile({super.key, required this.label, required this.state, required this.onTap});

  final String label;
  final OptionState state;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final (Color? background, IconData? icon) = switch (state) {
      OptionState.correct => (colors.tertiaryContainer, Icons.check_circle),
      OptionState.wrong => (colors.errorContainer, Icons.cancel),
      _ => (null, null),
    };
    return Card(
      color: background,
      child: ListTile(
        onTap: onTap,
        enabled: state != OptionState.dimmed,
        title: Text(label),
        trailing: icon == null ? null : Icon(icon),
      ),
    );
  }
}
