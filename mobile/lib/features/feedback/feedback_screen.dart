import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/errors.dart';
import '../../design/design.dart';
import 'feedback_repository.dart';

/// "Send feedback": a kind and a message, posted to POST /api/feedback with the app version and platform.
class FeedbackScreen extends ConsumerStatefulWidget {
  const FeedbackScreen({super.key, this.screen});

  static const maxLength = 2000;

  /// Where the learner opened the form, sent along to help reproduce problems.
  final String? screen;

  @override
  ConsumerState<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends ConsumerState<FeedbackScreen> {
  final _message = TextEditingController();
  FeedbackKind _kind = FeedbackKind.bug;
  bool _sending = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _message.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    setState(() {
      _sending = true;
      _error = null;
    });
    try {
      await ref.read(feedbackRepositoryProvider).send(kind: _kind, message: _message.text.trim(), screen: widget.screen);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Thanks! Your feedback was sent.')));
      context.pop();
    } catch (e) {
      if (mounted) setState(() => _error = friendlyMessage(e, fallback: "Your feedback couldn't be sent. Please try again."));
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final canSend = _message.text.trim().isNotEmpty && !_sending;
    return Scaffold(
      appBar: AppBar(title: const Text('Send feedback')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(Space.screenX, 8, Space.screenX, 24),
          children: [
            Text.rich(
              const TextSpan(children: [
                TextSpan(text: 'Letters to the '),
                TextSpan(text: 'editor.', style: TextStyle(fontStyle: FontStyle.italic)),
              ]),
              style: Typo.headlineL,
            ),
            const SizedBox(height: 10),
            Text('What would you like to tell us? Bugs, ideas and wrong explanations all help.', style: Typo.body),
            const SizedBox(height: 20),
            SegmentedButton<FeedbackKind>(
              key: const Key('feedback-kind'),
              segments: [
                for (final k in FeedbackKind.values)
                  ButtonSegment(value: k, label: Text(k.label, key: Key('feedback-${k.name}'))),
              ],
              selected: {_kind},
              onSelectionChanged: (v) => setState(() => _kind = v.first),
            ),
            const SizedBox(height: 16),
            TextField(
              key: const Key('feedback-message'),
              controller: _message,
              minLines: 5,
              maxLines: 10,
              maxLength: FeedbackScreen.maxLength,
              decoration: const InputDecoration(hintText: 'What happened, or what would you change?'),
            ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(_error!, style: Typo.body.copyWith(color: Palette.vermilionText)),
              ),
            const SizedBox(height: 8),
            FilledButton(
              key: const Key('feedback-send'),
              onPressed: canSend ? _send : null,
              child: Text(_sending ? 'Sending…' : 'Send to the editors'),
            ),
          ],
        ),
      ),
    );
  }
}
