import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../reader_settings.dart';

/// Reads the current sentence aloud; speed 0.75x or 1x.
class PlaybackBar extends ConsumerWidget {
  const PlaybackBar({
    super.key,
    required this.current,
    required this.total,
    required this.speaking,
    required this.onPlay,
    required this.onStop,
  });

  final int current; // 0-based
  final int total;
  final bool speaking;
  final VoidCallback onPlay;
  final VoidCallback onStop;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final speed = ref.watch(readerSettingsProvider).speed;
    return BottomAppBar(
      height: 64,
      child: Row(
        children: [
          IconButton.filled(
            key: const Key('play'),
            tooltip: speaking ? 'Stop' : 'Read sentence aloud',
            onPressed: speaking ? onStop : onPlay,
            icon: Icon(speaking ? Icons.stop : Icons.play_arrow),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text('Sentence ${current + 1} of $total')),
          SegmentedButton<double>(
            key: const Key('speed'),
            showSelectedIcon: false,
            segments: [
              for (final s in speechSpeeds)
                ButtonSegment(value: s, label: Text('${s == 1.0 ? '1' : s}x', key: Key('speed-$s'))),
            ],
            selected: {speed},
            onSelectionChanged: (v) => ref.read(readerSettingsProvider.notifier).setSpeed(v.first),
          ),
        ],
      ),
    );
  }
}
