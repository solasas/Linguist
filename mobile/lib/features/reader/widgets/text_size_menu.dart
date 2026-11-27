import 'package:flutter/material.dart';

import '../reader_settings.dart';

class TextSizeMenu extends StatelessWidget {
  const TextSizeMenu({super.key, required this.scale, required this.onSelected});

  final double scale;
  final ValueChanged<double> onSelected;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<double>(
      key: const Key('text-size'),
      tooltip: 'Text size',
      icon: const Icon(Icons.format_size),
      initialValue: scale,
      onSelected: onSelected,
      itemBuilder: (_) => [
        for (final entry in textScales.entries)
          PopupMenuItem(key: Key('text-size-${entry.key}'), value: entry.value, child: Text(entry.key)),
      ],
    );
  }
}
