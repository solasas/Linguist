import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/labels.dart';
import '../../../core/widgets/hindi_text.dart';
import '../../../design/design.dart';
import '../../vocabulary/vocab_word.dart';
import 'highlighted_sentence.dart';

/// A paper card: header (word type, when saved, listen), then the story sentence; tap to see "It means", the translation and a tip.
class Flashcard extends ConsumerWidget {
  const Flashcard({super.key, required this.word, required this.flipped, required this.onTap, this.onListen});

  final VocabWord word;
  final bool flipped;
  final VoidCallback onTap;
  final VoidCallback? onListen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final meaning = word.meaning;
    final saved = word.savedAt == null ? null : DateTime.now().difference(word.savedAt!).inDays;
    final header = [
      if ((meaning?.partOfSpeech ?? word.partOfSpeech) case final pos when pos != 'X')
        capitalize(pos.toLowerCase()), // X = unknown (Hindi)
      if (saved != null) saved == 0 ? 'saved today' : 'saved $saved ${saved == 1 ? 'day' : 'days'} ago',
    ].join(' · ');
    final dim = Typo.body(14, color: Signal.textOnPaperMuted);
    return Material(
      key: const Key('flashcard'),
      color: Signal.paper,
      borderRadius: Corners.card,
      clipBehavior: Clip.antiAlias,
      elevation: 0,
      child: InkWell(
        onTap: onTap,
        child: SizedBox.expand(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(22, 20, 12, 16),
                  decoration: const BoxDecoration(
                    border: Border(bottom: BorderSide(color: Signal.paperRule)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(child: Label(header, color: Signal.textOnPaperMuted)),
                          if (onListen != null)
                            IconButton(
                              tooltip: 'Listen',
                              onPressed: onListen,
                              icon: const Icon(Icons.volume_up_outlined, color: Signal.textOnPaper),
                            ),
                        ],
                      ),
                      HindiText(
                        word.headword,
                        key: const Key('card-word'),
                        style: Typo.cardWord.copyWith(color: Signal.textOnPaper),
                      ),
                      ScriptLine(word.headword, style: Typo.body(18, color: Signal.textOnPaperSoft)),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(22, 18, 22, 22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (flipped) ...[
                        Text('It means', style: dim),
                        const SizedBox(height: 2),
                        Text(
                          word.shortMeaning ?? 'No meaning was saved with this word.',
                          key: const Key('card-meaning'),
                          style: Typo.body(24, weight: 700, color: Signal.textOnPaper),
                        ),
                        if (meaning != null && meaning.otherMeanings.isNotEmpty)
                          Text('Also: ${meaning.otherMeanings.join(', ')}', style: dim),
                        const SizedBox(height: 22),
                      ],
                      if (word.sentence != null) ...[
                        HindiText(
                          word.sourceTitle == null ? 'From your story' : 'From your story, ${word.sourceTitle}',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: dim,
                        ),
                        const SizedBox(height: 6),
                        HighlightedSentence(
                          sentence: word.sentence!,
                          word: word.surfaceForm,
                          style: Typo.body(19, height: 1.6, color: Signal.textOnPaper),
                        ),
                      ],
                      if (word.sentence != null)
                        ScriptLine(word.sentence!, style: Typo.body(14, height: 1.45, color: Signal.textOnPaperMuted)),
                      if (flipped && meaning?.sentenceTranslation != null) ...[
                        const SizedBox(height: 6),
                        Text(
                          meaning!.sentenceTranslation!,
                          style: Typo.body(16, height: 1.5, color: Signal.textOnPaperSoft),
                        ),
                      ],
                      if (flipped && meaning != null && word.sentence == null) ...[
                        Text(meaning.example.sentence, style: Typo.body(18, color: Signal.textOnPaper)),
                        Text(meaning.example.translation, style: dim),
                      ],
                      if (flipped && _tip(word) != null) ...[
                        const SizedBox(height: 20),
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: 'Tip: ',
                                style: Typo.body(15, weight: 700, color: Signal.textOnPaper),
                              ),
                              TextSpan(
                                text: ref.shown(_tip(word)!),
                                style: Typo.body(15, color: Signal.textOnPaperSoft),
                              ),
                            ],
                          ),
                        ),
                      ],
                      if (!flipped) ...[const SizedBox(height: 26), Text('Tap to see what it means', style: dim)],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// The model's memory tip, else the word's parts ("vor (before) + schlagen (put out)").
  static String? _tip(VocabWord w) {
    final m = w.meaning;
    if (m == null) return null;
    if (m.tip != null && m.tip!.isNotEmpty) return m.tip;
    final parts = m.parts ?? const [];
    if (parts.length < 2) return null;
    return parts.map((p) => '${p.text} (${p.meaning})').join(' + ');
  }
}
