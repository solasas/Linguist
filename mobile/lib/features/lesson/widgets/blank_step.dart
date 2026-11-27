import 'package:flutter/material.dart';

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
        Text('Fill in the blank', style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 8),
        Text(widget.blank.sentenceWithBlank, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        TextField(
          key: const Key('blank-input'),
          controller: _controller,
          autocorrect: false,
          decoration: InputDecoration(labelText: 'Missing word', helperText: hint == null ? null : 'Hint: $hint'),
          onChanged: widget.onChanged,
        ),
      ],
    );
  }
}
