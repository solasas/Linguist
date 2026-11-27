import 'package:flutter/material.dart';

import '../../../core/labels.dart';
import '../../../design/design.dart';
import '../vocab_word.dart';

/// A saved word: article in vermilion italic, the word, its meaning, and DUE / IN n DAYS / MASTERED.
class WordTile extends StatelessWidget {
  const WordTile({super.key, required this.word, this.now});

  final VocabWord word;
  final DateTime? now; // for tests

  Widget _status() {
    if (word.due) return const StatusChip.due();
    if (word.mastered) return const StatusChip.mastered();
    final dueAt = word.dueAt;
    if (dueAt == null) return const SizedBox.shrink();
    final days = dueAt.difference(now ?? DateTime.now()).inHours / 24;
    final n = days.ceil().clamp(1, 9999);
    return StatusChip.scheduled(n == 1 ? 'Tomorrow' : 'In $n days');
  }

  @override
  Widget build(BuildContext context) {
    final meaning = word.shortMeaning;
    final article = definiteArticle(word.language, word.meaning?.gender,
        partOfSpeech: word.meaning?.partOfSpeech ?? word.partOfSpeech);
    final seenAs = word.surfaceForm != word.headword ? 'seen as “${word.surfaceForm}”' : null;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Palette.rule))),
      child: Row(children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
              if (article != null)
                Text('$article ', style: Typo.listWord.copyWith(fontSize: 30, color: Palette.vermilionText, fontStyle: FontStyle.italic)),
              Flexible(child: Text(word.headword, style: Typo.listWord.copyWith(fontSize: 30))),
            ]),
            if (meaning != null || seenAs != null)
              Text([?meaning, ?seenAs].join(' · '), maxLines: 1, overflow: TextOverflow.ellipsis,
                  style: Typo.body.copyWith(fontSize: 16, color: Palette.inkMuted)),
          ]),
        ),
        const SizedBox(width: 10),
        _status(),
      ]),
    );
  }
}
