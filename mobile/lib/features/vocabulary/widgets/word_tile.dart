import 'package:flutter/material.dart';

import '../../../core/labels.dart';
import '../../../core/widgets/romanized.dart';
import '../../../design/design.dart';
import '../vocab_word.dart';

/// A saved word: article (muted), the word, its meaning and its state.
class WordTile extends StatelessWidget {
  const WordTile({super.key, required this.word});

  final VocabWord word;

  @override
  Widget build(BuildContext context) {
    final meaning = word.shortMeaning;
    final article = definiteArticle(word.language, word.meaning?.gender,
        partOfSpeech: word.meaning?.partOfSpeech ?? word.partOfSpeech);
    final seenAs = word.surfaceForm != word.headword ? word.surfaceForm : null;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: Space.rowY),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Signal.rule))),
      child: Row(children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
              if (article != null) Text('$article ', style: Typo.display(19, color: Signal.textMuted)),
              Flexible(child: Text(word.headword, style: Typo.rowHeadline.fitting(word.headword))),
            ]),
            Romanized(word.headword, padding: EdgeInsets.zero, style: Typo.body(14, color: Signal.textSoft)),
            if (meaning != null || seenAs != null) ...[
              const SizedBox(height: 4),
              Text([?seenAs, ?meaning].join(' · '), maxLines: 1, overflow: TextOverflow.ellipsis,
                  style: Typo.body(14, color: Signal.textMuted)),
            ],
          ]),
        ),
        const SizedBox(width: 10),
        if (word.due)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            color: Signal.signal,
            child: Text('Practise', style: Typo.body(12, weight: 700, color: Signal.ink)),
          )
        else if (word.mastered)
          Text('Known well', style: Typo.body(12, weight: 700, color: Signal.success)),
      ]),
    );
  }
}
