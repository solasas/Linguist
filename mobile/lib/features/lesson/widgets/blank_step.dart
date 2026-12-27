import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/romanize.dart';
import '../../../core/widgets/hindi_text.dart';
import '../../../design/design.dart';
import '../lesson_data.dart';

/// Fill in the blank. Graded at the end; case and surrounding spaces don't matter.
class BlankStepView extends ConsumerStatefulWidget {
  const BlankStepView({super.key, required this.blank, required this.value, required this.onChanged});

  final LessonBlank blank;
  final String value;
  final ValueChanged<String> onChanged;

  @override
  ConsumerState<BlankStepView> createState() => _BlankStepViewState();
}

class _BlankStepViewState extends ConsumerState<BlankStepView> {
  late final _controller = TextEditingController(text: widget.value);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hint = widget.blank.hint;
    final help = [
      if (hint != null) 'Hint: ${ref.shown(hint)}',
      if (hasDevanagari(widget.blank.sentenceWithBlank)) 'You can type it in English letters.',
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Label('Fill the gap'),
        const SizedBox(height: 12),
        HindiText(widget.blank.sentenceWithBlank, style: Typo.question),
        ScriptLine(widget.blank.sentenceWithBlank, style: Typo.body(16, height: 1.4, color: Signal.textSoft)),
        const SizedBox(height: 22),
        TextField(
          key: const Key('blank-input'),
          controller: _controller,
          autocorrect: false,
          enableSuggestions: false,
          decoration: InputDecoration(labelText: 'Missing word', helperText: help.isEmpty ? null : help.join('\n'), helperMaxLines: 4),
          onChanged: widget.onChanged,
        ),
      ],
    );
  }
}
