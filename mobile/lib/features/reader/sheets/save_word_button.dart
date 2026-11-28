import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../api/export.dart';
import '../../../core/api_client.dart';
import '../../../core/errors.dart';
import '../../../design/design.dart';
import '../../progress/progress_repository.dart';
import '../../vocabulary/vocabulary_repository.dart';
import '../reader_providers.dart';
import '../reader_repository.dart';

/// "Save to my words" (ink, signal text): adds the word to the learner's vocabulary (POST /api/vocabulary).
class SaveWordButton extends ConsumerStatefulWidget {
  const SaveWordButton({
    super.key,
    required this.articleId,
    required this.sentenceId,
    required this.surfaceForm,
    required this.lemma,
    this.trailing,
  });

  final int articleId;
  final int sentenceId;
  final String surfaceForm;
  final String lemma;
  final Widget? trailing;

  @override
  ConsumerState<SaveWordButton> createState() => _SaveWordButtonState();
}

class _SaveWordButtonState extends ConsumerState<SaveWordButton> {
  bool _saving = false;
  String? _message;

  Future<void> _save() async {
    setState(() {
      _saving = true;
      _message = null;
    });
    try {
      await ref.read(readerRepositoryProvider).saveWord(SaveWordRequest(
            sourceContentItemId: widget.articleId,
            sentenceId: widget.sentenceId,
            surfaceForm: widget.surfaceForm,
            lemma: widget.lemma,
          ));
      ref.read(savedWordsProvider.notifier).add(widget.articleId, widget.surfaceForm);
      ref.invalidate(vocabularyProvider);
      ref.invalidate(progressProvider); // words to practise on Today and Progress
    } catch (e) {
      if (e is ApiException && e.status == 409) {
        ref.read(savedWordsProvider.notifier).add(widget.articleId, widget.surfaceForm);
      } else if (mounted) {
        setState(() => _message = friendlyMessage(e, fallback: "The word couldn't be saved. Please try again."));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final saved = ref.watch(savedWordsProvider).contains(SavedWords.key(widget.articleId, widget.surfaceForm));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(children: [
          Expanded(
            child: InkButton(
              key: const Key('save-word'),
              label: saved ? '✓ Saved to my words' : (_saving ? 'Saving…' : 'Save to my words'),
              center: true,
              onPressed: saved || _saving ? null : _save,
            ),
          ),
          if (widget.trailing != null) ...[const SizedBox(width: 18), widget.trailing!],
        ]),
        if (_message != null)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Text(_message!, style: Typo.body(14, color: Signal.textOnPaper)),
          ),
      ],
    );
  }
}
