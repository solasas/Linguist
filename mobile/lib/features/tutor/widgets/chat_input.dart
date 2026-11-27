import 'package:flutter/material.dart';

import '../../../design/design.dart';

/// Pill input on raised paper with a round highlighter send button.
class ChatInput extends StatefulWidget {
  const ChatInput({super.key, required this.enabled, required this.onSend, this.initialText = '', this.hint});

  final bool enabled;
  final ValueChanged<String> onSend;
  final String initialText;
  final String? hint;

  @override
  State<ChatInput> createState() => _ChatInputState();
}

class _ChatInputState extends State<ChatInput> {
  late final _controller = TextEditingController(text: widget.initialText);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty || !widget.enabled) return;
    widget.onSend(text);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 6, 16, 12),
        child: Container(
          padding: const EdgeInsets.fromLTRB(22, 6, 6, 6),
          decoration: BoxDecoration(
            color: Palette.paperRaised,
            border: Border.all(color: Palette.ink, width: 1.5),
            borderRadius: BorderRadius.circular(Radii.chip),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  key: const Key('chat-input'),
                  controller: _controller,
                  minLines: 1,
                  maxLines: 4,
                  maxLength: 1000,
                  textInputAction: TextInputAction.send,
                  autocorrect: false, // the keyboard's autocorrect would "fix" the learner's German or French
                  enableSuggestions: false,
                  onSubmitted: (_) => _send(),
                  style: Typo.body.copyWith(fontSize: 18, color: Palette.ink),
                  decoration: InputDecoration(
                    hintText: widget.hint ?? 'Write in the language you are learning',
                    counterText: '',
                    filled: false,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Semantics(
                button: true,
                label: 'Send',
                excludeSemantics: true,
                child: Opacity(
                  opacity: widget.enabled ? 1 : 0.5,
                  child: Material(
                    shape: const CircleBorder(),
                    clipBehavior: Clip.antiAlias,
                    color: Colors.transparent,
                    child: Ink(
                      width: 56,
                      height: 56,
                      decoration: const BoxDecoration(shape: BoxShape.circle, gradient: Palette.highlighter),
                      child: InkWell(
                        key: const Key('chat-send'),
                        onTap: widget.enabled ? _send : null,
                        child: const Icon(Icons.arrow_forward, color: Palette.ink),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
