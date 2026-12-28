import 'package:flutter/material.dart';

import '../../../core/widgets/hindi_text.dart';
import '../../../design/design.dart';
import '../chat_message.dart';

/// The tutor's message (left, ink bubble): reply and follow-up, the translation under a rule, and listen.
class TutorBubble extends StatelessWidget {
  const TutorBubble({super.key, required this.message, required this.onPlay, this.showTranslation = true,
      this.simpler});

  final ChatMessage message;
  final VoidCallback onPlay;
  final bool showTranslation;
  final ({String text, String translation})? simpler; // "Say it simpler" for this message

  @override
  Widget build(BuildContext context) {
    final followUp = message.followUp;
    final translation = message.translation;
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 310),
        padding: const EdgeInsets.fromLTRB(16, 14, 6, 14),
        decoration: const BoxDecoration(color: Signal.inkBubble, borderRadius: Corners.card),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              HindiText(message.text, style: Typo.body(16, height: 1.45)),
              if (followUp != null && followUp.isNotEmpty) HindiText(followUp, style: Typo.body(16, height: 1.45)),
              ScriptLine([message.text, ?followUp].join(' '), style: Typo.body(14, height: 1.45, color: Signal.textSoft)),
              if (showTranslation && translation != null && translation.isNotEmpty) ...[
                const SizedBox(height: 10),
                const Hairline(color: Signal.emptyBar),
                const SizedBox(height: 10),
                Text(translation, style: Typo.body(14, height: 1.45, color: Signal.textMuted)),
              ],
              if (simpler != null) ...[
                const SizedBox(height: 12),
                const Label('Simpler'),
                const SizedBox(height: 4),
                HindiText(simpler!.text, key: Key('simpler-${message.id}'), style: Typo.body(16, height: 1.45)),
                ScriptLine(simpler!.text, style: Typo.body(14, height: 1.45, color: Signal.textSoft)),
                if (showTranslation) Text(simpler!.translation, style: Typo.body(14, color: Signal.textMuted)),
              ],
            ]),
          ),
          IconButton(
            key: Key('play-${message.id}'),
            tooltip: 'Listen',
            visualDensity: VisualDensity.compact,
            icon: const Icon(Icons.volume_up_outlined, size: 20, color: Signal.textMuted),
            onPressed: onPlay,
          ),
        ]),
      ),
    );
  }
}
