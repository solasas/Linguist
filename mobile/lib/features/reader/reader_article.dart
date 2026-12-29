import '../../api/export.dart';
import 'tokenizer.dart';

class ReaderSentence {
  const ReaderSentence({required this.id, required this.text, this.newWords = const [], this.tooHard = false});

  final int id;
  final String text;

  /// Words the learner will probably look up, as [start, end) offsets into [text].
  final List<(int, int)> newWords;

  /// Has so many new words that an easier version is asked for.
  final bool tooHard;
}

/// A sentence rewritten with words this learner knows. [key] goes with requests about a word in [text].
class EasierSentence {
  const EasierSentence({required this.text, required this.key, this.newWords = const []});

  final String text;
  final String key;
  final List<(int, int)> newWords;
}

List<(int, int)> _spans(List<WordSpan>? words, String text) => [
      for (final w in words ?? const <WordSpan>[])
        if (w.start != null && w.end != null && w.start! >= 0 && w.end! <= text.length && w.start! < w.end!)
          (w.start!, w.end!),
    ];

/// POST /api/articles/{id}/easier by sentence id.
Map<int, EasierSentence> easierFromApi(EasierView view) => {
      for (final s in view.sentences ?? const <EasierSentenceView>[])
        if (s.sentenceId != null && s.text != null && s.easierKey != null)
          s.sentenceId!: EasierSentence(text: s.text!, key: s.easierKey!, newWords: _spans(s.newWords, s.text!)),
    };

/// Whether a tap would ask for exactly this word: the app also taps "E-Auto", of which the backend may know "Auto".
bool _isTappable(ArticleView view, PreloadWord word) {
  final text = view.sentences?.where((s) => s.id == word.sentenceId).firstOrNull?.text;
  return text != null && tokenize(text).contains(Token(word.surfaceForm!, isWord: true));
}

/// GET /api/articles/{id} for the reader. Sentences without id or text are skipped.
class ReaderArticle {
  const ReaderArticle({
    required this.id,
    required this.title,
    required this.language,
    required this.source,
    required this.sentences,
    this.cefrEstimate,
    this.readingMinutes = 1,
    this.preload = const [],
  });

  final int id;
  final String title;
  final String language; // BCP 47
  final String source;
  final String? cefrEstimate;
  final int readingMinutes; // the backend's estimate, the same as in the feed
  final List<ReaderSentence> sentences;

  /// Words to fetch the explanation of before they are tapped, most useful first.
  final List<({int sentenceId, String surfaceForm})> preload;

  factory ReaderArticle.fromApi(ArticleView view) => ReaderArticle(
        id: view.id ?? 0,
        title: view.title ?? '',
        language: view.language ?? '',
        source: view.source?.name ?? '',
        cefrEstimate: view.cefrEstimate,
        readingMinutes: view.readingMinutes ?? 1,
        sentences: [
          for (final s in view.sentences ?? const <SentenceView>[])
            if (s.id != null && s.text != null)
              ReaderSentence(id: s.id!, text: s.text!, newWords: _spans(s.newWords, s.text!), tooHard: s.tooHard ?? false),
        ],
        preload: [
          for (final w in view.preload ?? const <PreloadWord>[])
            if (w.sentenceId != null && w.surfaceForm != null && _isTappable(view, w))
              (sentenceId: w.sentenceId!, surfaceForm: w.surfaceForm!),
        ],
      );
}
