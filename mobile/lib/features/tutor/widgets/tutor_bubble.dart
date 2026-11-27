import 'package:flutter/material.dart';

import '../chat_message.dart';

/// The tutor's message (left): reply, follow-up question and a play button.
class TutorBubble extends StatelessWidget {
  const TutorBubble({super.key, required this.message, required this.onPlay});

  final ChatMessage message;
  final VoidCallback onPlay;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final followUp = message.followUp;
    return Align(
      alignment: Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.85),
        child: Container(
          padding: const EdgeInsets.fromLTRB(14, 10, 4, 10),
          decoration: BoxDecoration(color: colors.surfaceContainerHigh, borderRadius: BorderRadius.circular(16)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(message.text),
                    if (followUp != null && followUp.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(followUp, style: const TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  ],
                ),
              ),
              IconButton(
                key: Key('play-${message.id}'),
                tooltip: 'Read aloud',
                visualDensity: VisualDensity.compact,
                icon: const Icon(Icons.volume_up_outlined),
                onPressed: onPlay,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
