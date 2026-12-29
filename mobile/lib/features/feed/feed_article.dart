import '../../api/export.dart';

/// A feed card's data. Built from the generated [FeedItem]; items without id or title are skipped.
class FeedArticle {
  const FeedArticle({
    required this.id,
    required this.title,
    required this.source,
    required this.readingMinutes,
    required this.teaser,
    this.cefrEstimate,
    this.publishedAt,
    this.topic,
    this.knownPercent = 100,
    this.newWordCount = 0,
    this.sources = 1,
    this.openedVersions = 0,
  });

  final int id;
  final String title;
  final String source;
  final String? cefrEstimate;
  final DateTime? publishedAt;
  final int readingMinutes;
  final String teaser;
  final String? topic; // e.g. "politics"; null when unknown
  final int knownPercent; // share of the words the learner probably knows
  final int newWordCount; // different words that are probably new
  final int sources; // how many sources have this story; this is the easiest version not opened yet
  final int openedVersions; // how many of them the learner has opened

  static FeedArticle? fromApi(FeedItem item) {
    final id = item.id;
    final title = item.title;
    if (id == null || title == null) return null;
    return FeedArticle(
      id: id,
      title: title,
      source: item.source ?? '',
      cefrEstimate: item.cefrEstimate,
      publishedAt: item.publishedAt,
      readingMinutes: item.readingMinutes ?? 1,
      teaser: item.teaser ?? '',
      topic: item.topic,
      knownPercent: item.knownPercent ?? 100,
      newWordCount: item.newWordCount ?? 0,
      sources: item.sources ?? 1,
      openedVersions: item.openedVersions ?? 0,
    );
  }
}

/// One page of GET /api/feed.
class FeedPageResult {
  const FeedPageResult({required this.articles, required this.hasMore});

  final List<FeedArticle> articles;
  final bool hasMore;
}
