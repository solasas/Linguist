import 'package:flutter/material.dart';

import '../../../design/design.dart';
import '../chat_message.dart';

/// The tutor's message: "TUTOR", the reply in the reading serif, the follow-up in bold, and "Listen".
class TutorBubble extends StatelessWidget {
  const TutorBubble({super.key, required this.message, required this.onPlay});

  final ChatMessage message;
  final VoidCallback onPlay;

  @override
  Widget build(BuildContext context) {
    final followUp = message.followUp;
    return Padding(
      padding: const EdgeInsets.only(right: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Kicker('Tutor', color: Palette.vermilionText),
          const SizedBox(height: 8),
          Text(message.text, style: Typo.tutorBody.copyWith(fontSize: 22)),
          if (followUp != null && followUp.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(followUp, style: Typo.tutorBody.copyWith(fontSize: 22, fontWeight: FontWeight.w500)),
          ],
          const SizedBox(height: 10),
          OutlinedButton.icon(
            key: Key('play-${message.id}'),
            style: OutlinedButton.styleFrom(minimumSize: const Size(0, 44), padding: const EdgeInsets.symmetric(horizontal: 18)),
            onPressed: onPlay,
            icon: const Icon(Icons.play_arrow, size: 22),
            label: const Text('Listen'),
          ),
        ],
      ),
    );
  }
}
