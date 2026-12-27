import 'package:flutter/material.dart';

import '../../../core/widgets/romanized.dart';
import '../../../design/design.dart';
import '../lesson_data.dart';

/// Fill in the blank. Graded at the end; case and surrounding spaces don't matter.
class BlankStepView extends StatefulWidget {
  const BlankStepView({super.key, required this.blank, required this.value, required this.onChanged});

  final LessonBlank blank;
  final String value;
  final ValueChanged<String> onChanged;

  @override
  State<BlankStepView> createState() => _BlankStepViewState();
}

class _BlankStepViewState extends State<BlankStepView> {
  late final _controller = TextEditingController(text: widget.value);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hint = widget.blank.hint;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Label('Fill the gap'),
        const SizedBox(height: 12),
        Text(widget.blank.sentenceWithBlank, style: Typo.question.fitting(widget.blank.sentenceWithBlank)),
        Romanized(widget.blank.sentenceWithBlank, style: Typo.body(16, height: 1.4, color: Signal.textSoft)),
        const SizedBox(height: 22),
        TextField(
          key: const Key('blank-input'),
          controller: _controller,
          autocorrect: false,
          enableSuggestions: false,
          decoration: InputDecoration(labelText: 'Missing word', helperText: hint == null ? null : 'Hint: $hint'),
          onChanged: widget.onChanged,
        ),
      ],
    );
  }
}
