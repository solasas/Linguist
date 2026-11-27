import 'package:flutter/material.dart';

import '../../../design/design.dart';
import '../../vocabulary/vocab_word.dart';
import 'highlighted_sentence.dart';

/// Part of speech, level and source; the word; and its sentence from the article.
class CardFront extends StatelessWidget {
  const CardFront({super.key, required this.word});

  final VocabWord word;

  @override
  Widget build(BuildContext context) {
    final sentence = word.sentence;
    final level = word.meaning?.cefrLevel;
    final source = word.sourceTitle;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text([word.meaning?.partOfSpeech ?? word.partOfSpeech, ?level].join(' · ').toUpperCase(),
              style: Typo.micro.copyWith(fontSize: 11, letterSpacing: 1.6)),
          const SizedBox(width: 12),
          if (source != null)
            Expanded(
              child: Text('FROM: ${source.toUpperCase()}', textAlign: TextAlign.end, maxLines: 1,
                  overflow: TextOverflow.ellipsis, style: Typo.micro.copyWith(fontSize: 11, letterSpacing: 1.6)),
            ),
        ]),
        const SizedBox(height: 14),
        Text(word.headword, key: const Key('card-word'), style: Typo.screenTitle.copyWith(fontSize: 58)),
        if (sentence != null) ...[
          const SizedBox(height: 14),
          HighlightedSentence(sentence: sentence, word: word.surfaceForm,
              style: Typo.articleBody.copyWith(color: Palette.inkBody, fontSize: 19)),
        ],
      ],
    );
  }
}
