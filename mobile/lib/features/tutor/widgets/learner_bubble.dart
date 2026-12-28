import 'package:flutter/material.dart';

import '../../../design/design.dart';
import '../chat_message.dart';
import 'correction_tile.dart';

/// The learner's message on paper (right), with the tutor's corrections in an ink card underneath.
class LearnerBubble extends StatelessWidget {
  const LearnerBubble({super.key, required this.message, this.pending = false});

  final ChatMessage message;
  final bool pending;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
      Opacity(
        opacity: pending ? 0.6 : 1,
        child: Container(
          constraints: const BoxConstraints(maxWidth: 280),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: const BoxDecoration(color: Signal.paper, borderRadius: Corners.card),
          child: Text(message.text, style: Typo.body(16, height: 1.45, color: Signal.textOnPaper)),
        ),
      ),
      if (message.corrections.isNotEmpty)
        Container(
          key: Key('corrections-${message.id}'),
          margin: const EdgeInsets.only(top: 10, left: 40),
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
          decoration: const BoxDecoration(
            color: Signal.inkRaised,
            borderRadius: Corners.card,
            border: Border.fromBorderSide(BorderSide(color: Signal.rule)),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Label(message.corrections.length == 1 ? 'One small fix' : '${message.corrections.length} small fixes'),
            for (final c in message.corrections) CorrectionTile(correction: c, sentence: message.text),
          ]),
        ),
    ]);
  }
}
