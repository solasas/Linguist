import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/labels.dart';
import '../progress_data.dart';

/// The most frequent kinds of mistakes (last 14 days); tapping one starts a tutor chat focused on it.
class WeakAreasList extends StatelessWidget {
  const WeakAreasList({super.key, required this.areas});

  final List<WeakAreaStat> areas;

  @override
  Widget build(BuildContext context) {
    if (areas.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Text('No mistakes recorded in the last 14 days. Chat with the tutor to find your weak spots.'),
      );
    }
    return Column(
      children: [
        for (final area in areas)
          ListTile(
            key: Key('weak-${area.category}'),
            leading: const Icon(Icons.trending_down),
            title: Text(mistakeCategoryLabel(area.category)),
            subtitle: Text('${area.count} ${area.count == 1 ? 'mistake' : 'mistakes'} · practise with the tutor'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/chat?focus=${area.category}'),
          ),
      ],
    );
  }
}
