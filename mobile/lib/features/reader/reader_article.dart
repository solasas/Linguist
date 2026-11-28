import '../../api/export.dart';

class ReaderSentence {
  const ReaderSentence({required this.id, required this.text, this.newWords = const []});

  final int id;
  final String text;

  /// Words probably new to the learner, as [start, end) offsets into [text].
  final List<(int, int)> newWords;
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
  });

  final int id;
  final String title;
  final String language; // BCP 47
  final String source;
  final String? cefrEstimate;
  final List<ReaderSentence> sentences;

  /// About how long the article takes to read (200 words a minute, at least 1).
  int get readingMinutes {
    final words = sentences.fold(0, (n, s) => n + s.text.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).length);
    return (words / 200).ceil().clamp(1, 999);
  }

  factory ReaderArticle.fromApi(ArticleView view) => ReaderArticle(
        id: view.id ?? 0,
        title: view.title ?? '',
        language: view.language ?? '',
        source: view.source?.name ?? '',
        cefrEstimate: view.cefrEstimate,
        sentences: [
          for (final s in view.sentences ?? const <SentenceView>[])
            if (s.id != null && s.text != null)
              ReaderSentence(id: s.id!, text: s.text!, newWords: [
                for (final w in s.newWords ?? const <WordSpan>[])
                  if (w.start != null && w.end != null && w.start! >= 0 && w.end! <= s.text!.length && w.start! < w.end!)
                    (w.start!, w.end!),
              ]),
        ],
      );
}
