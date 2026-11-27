import 'package:flutter/material.dart';

import '../../../design/design.dart';
import '../lesson_data.dart';

/// Fill in the blank. Graded at the end; case and surrounding spaces don't matter.
class BlankStepView extends StatefulWidget {
  const BlankStepView({
    super.key,
    required this.blank,
    required this.number,
    required this.total,
    required this.value,
    required this.onChanged,
  });

  final LessonBlank blank;
  final int number;
  final int total;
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
        Kicker('Fill the blank ${widget.number} of ${widget.total}', color: Palette.vermilionText),
        const SizedBox(height: 12),
        Text(widget.blank.sentenceWithBlank, style: Typo.headlineM),
        const SizedBox(height: 22),
        TextField(
          key: const Key('blank-input'),
          controller: _controller,
          autocorrect: false,
          style: Typo.tutorBody,
          decoration: InputDecoration(labelText: 'Missing word', helperText: hint == null ? null : 'Hint: $hint'),
          onChanged: widget.onChanged,
        ),
      ],
    );
  }
}
