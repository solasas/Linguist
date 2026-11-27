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

/// "Save to my words": adds the word to the learner's vocabulary (POST /api/vocabulary).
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

  /// Shown to the right of the button (the speaker).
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
      ref.invalidate(progressProvider); // words due on Home and Progress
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
            child: saved
                ? Container(
                    key: const Key('save-word'),
                    height: 60,
                    decoration: BoxDecoration(
                      border: Border.all(color: Palette.highlightB, width: 1.5),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      const Icon(Icons.check, color: Palette.highlightB, size: 20),
                      const SizedBox(width: 8),
                      Text('Saved to my words', style: Typo.button.copyWith(color: Palette.highlightB)),
                    ]),
                  )
                : HighlighterButton(
                    key: const Key('save-word'),
                    label: _saving ? 'Saving…' : 'Save to my words',
                    height: 60,
                    onPressed: _saving ? null : _save,
                  ),
          ),
          if (widget.trailing != null) ...[const SizedBox(width: 14), widget.trailing!],
        ]),
        if (_message != null)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Text(_message!, style: Typo.body.copyWith(color: Palette.coralOnInk)),
          ),
      ],
    );
  }
}
