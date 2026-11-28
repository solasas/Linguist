import 'package:flutter/material.dart';

import '../../../design/design.dart';

/// "Answer in German…" with a square signal send button.
class ChatInput extends StatelessWidget {
  const ChatInput({super.key, required this.controller, required this.enabled, required this.onSend, this.hint});

  final TextEditingController controller;
  final bool enabled;
  final ValueChanged<String> onSend;
  final String? hint;

  void _send() {
    final text = controller.text.trim();
    if (text.isEmpty || !enabled) return;
    onSend(text);
    controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Expanded(
        child: TextField(
          key: const Key('chat-input'),
          controller: controller,
          minLines: 1,
          maxLines: 4,
          maxLength: 1000,
          autocorrect: false, // the keyboard would "fix" the learner's German or French
          enableSuggestions: false,
          textInputAction: TextInputAction.send,
          onSubmitted: (_) => _send(),
          style: Typo.body(16),
          decoration: InputDecoration(hintText: hint ?? 'Answer in the language you are learning…', counterText: ''),
        ),
      ),
      const SizedBox(width: 10),
      SquareIconButton(
        key: const Key('chat-send'),
        icon: Icons.arrow_upward,
        tooltip: 'Send',
        size: 54,
        filled: true,
        onPressed: enabled ? _send : null,
      ),
    ]);
  }
}
