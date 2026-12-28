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
/// "I know this word" under it: the word stops counting as new (POST /api/vocabulary/known).
class SaveWordButton extends ConsumerStatefulWidget {
  const SaveWordButton({
    super.key,
    required this.articleId,
    required this.sentenceId,
    required this.surfaceForm,
    required this.lemma,
    this.easierKey,
    this.trailing,
  });

  final int articleId;
  final int sentenceId;
  final String surfaceForm;
  final String lemma;
  final String? easierKey;
  final Widget? trailing;

  @override
  ConsumerState<SaveWordButton> createState() => _SaveWordButtonState();
}

class _SaveWordButtonState extends ConsumerState<SaveWordButton> {
  bool _saving = false;
  String? _message;

  SaveWordRequest get _request => SaveWordRequest(
        sourceContentItemId: widget.articleId,
        sentenceId: widget.sentenceId,
        surfaceForm: widget.surfaceForm,
        lemma: widget.lemma,
        easierKey: widget.easierKey,
      );

  Future<void> _know() async {
    setState(() {
      _saving = true;
      _message = null;
    });
    try {
      await ref.read(readerRepositoryProvider).knowWord(_request);
      ref.read(knownNowProvider.notifier).add(widget.surfaceForm);
      ref.invalidate(vocabularyProvider);
      ref.invalidate(progressProvider);
    } catch (e) {
      if (mounted) setState(() => _message = friendlyMessage(e, fallback: "That couldn't be saved. Please try again."));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _save() async {
    setState(() {
      _saving = true;
      _message = null;
    });
    try {
      await ref.read(readerRepositoryProvider).saveWord(_request);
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
    final known = ref.watch(knownNowProvider).contains(widget.surfaceForm.toLowerCase());
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(children: [
          Expanded(
            child: InkButton(
              key: const Key('save-word'),
              label: saved ? '✓ Saved to my words' : (_saving ? 'Saving…' : 'Save to my words'),
              onPressed: saved || _saving ? null : _save,
            ),
          ),
          if (widget.trailing != null) ...[const SizedBox(width: 18), widget.trailing!],
        ]),
        TextButton(
          key: const Key('know-word'),
          onPressed: known || _saving ? null : _know,
          style: TextButton.styleFrom(
              foregroundColor: Signal.textOnPaper,
              disabledForegroundColor: Signal.textOnPaperMuted,
              minimumSize: const Size.fromHeight(Space.minTouch)),
          child: Text(known ? "✓ You know this word" : 'I know this word'),
        ),
        if (_message != null)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Text(_message!, style: Typo.body(14, color: Signal.textOnPaper)),
          ),
      ],
    );
  }
}
