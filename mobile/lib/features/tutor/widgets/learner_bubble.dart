import 'package:flutter/material.dart';

import '../chat_message.dart';
import 'correction_tile.dart';

/// The learner's message (right), with the tutor's corrections underneath.
class LearnerBubble extends StatelessWidget {
  const LearnerBubble({super.key, required this.message, this.pending = false});

  final ChatMessage message;
  final bool pending;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Align(
      alignment: Alignment.centerRight,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Opacity(
              opacity: pending ? 0.6 : 1,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(color: colors.primaryContainer, borderRadius: BorderRadius.circular(16)),
                child: Text(message.text, style: TextStyle(color: colors.onPrimaryContainer)),
              ),
            ),
            if (message.corrections.isNotEmpty)
              Container(
                key: Key('corrections-${message.id}'),
                margin: const EdgeInsets.only(top: 4),
                padding: const EdgeInsets.fromLTRB(12, 2, 12, 8),
                decoration: BoxDecoration(
                  border: Border.all(color: colors.outlineVariant),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [for (final c in message.corrections) CorrectionTile(correction: c)],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
