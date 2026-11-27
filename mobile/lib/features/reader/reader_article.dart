import '../../api/export.dart';

class ReaderSentence {
  const ReaderSentence({required this.id, required this.text});

  final int id;
  final String text;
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

  factory ReaderArticle.fromApi(ArticleView view) => ReaderArticle(
        id: view.id ?? 0,
        title: view.title ?? '',
        language: view.language ?? '',
        source: view.source?.name ?? '',
        cefrEstimate: view.cefrEstimate,
        sentences: [
          for (final s in view.sentences ?? const <SentenceView>[])
            if (s.id != null && s.text != null) ReaderSentence(id: s.id!, text: s.text!),
        ],
      );
}
