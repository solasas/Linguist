import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/labels.dart';
import '../../../core/widgets/romanized.dart';
import '../../../design/design.dart';
import '../../reader/reader_providers.dart';
import '../feed_article.dart';

String _number(int n) => n.toString().padLeft(2, '0');

/// "01 · POLITICS · 3 MIN".
String storyLabel(int number, FeedArticle a) =>
    [_number(number), if (a.topic != null) a.topic!, '${a.readingMinutes} min'].join(' · ').toUpperCase();

/// The lead story on paper: label row with the level, headline, a one-line teaser in the explanation language
/// (from the article summary; the first German sentence until it loads), how many words the learner knows, Read.
class LeadStoryCard extends ConsumerWidget {
  const LeadStoryCard({super.key, required this.article, required this.onRead});

  final FeedArticle article;
  final VoidCallback onRead;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(summaryProvider(article.id)).value?.summary;
    final teaser = summary != null ? firstSentence(summary) : article.teaser;
    return Material(
      color: Signal.paper,
      child: InkWell(
        onTap: onRead,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Row(children: [
              Expanded(child: Text(storyLabel(1, article), style: Typo.label.copyWith(color: Signal.textOnPaper))),
              if (article.cefrEstimate != null) Text(article.cefrEstimate!, style: Typo.label.copyWith(color: Signal.textOnPaper)),
            ]),
            const SizedBox(height: 10),
            Text(article.title, style: Typo.leadHeadline.copyWith(color: Signal.textOnPaper).fitting(article.title)),
            Romanized(article.title, style: Typo.body(14, height: 1.4, color: Signal.textOnPaperMuted)),
            if (teaser.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(teaser, key: const Key('lead-teaser'), maxLines: 3, overflow: TextOverflow.ellipsis,
                  style: Typo.body(16, height: 1.45, color: Signal.textOnPaperSoft)),
            ],
            const SizedBox(height: 18),
            Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(knownLine(article), style: Typo.body(13, weight: 600, color: Signal.textOnPaper)),
                  const SizedBox(height: 8),
                  KnownBar(knownPercent: article.knownPercent),
                ]),
              ),
              const SizedBox(width: 18),
              SizedBox(
                width: 120,
                child: InkButton(key: const Key('read-lead'), label: 'Read', arrow: true, center: true, onPressed: onRead),
              ),
            ]),
          ]),
        ),
      ),
    );
  }

  static String knownLine(FeedArticle a) =>
      'You know ${a.knownPercent}% of the words${a.newWordCount > 0 ? ' · ${a.newWordCount} new' : ''}';
}

/// A numbered story: number, headline and meta ("Cities · 4 min · 4 new words"), known % on the right.
class StoryRow extends StatelessWidget {
  const StoryRow({super.key, required this.article, required this.number, required this.onTap});

  final FeedArticle article;
  final int number;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final meta = [
      if (article.topic != null) capitalize(article.topic!),
      '${article.readingMinutes} min',
      if (article.newWordCount > 0) '${article.newWordCount} new ${article.newWordCount == 1 ? 'word' : 'words'}',
    ].join(' · ');
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: Space.rowY + 2),
        decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Signal.rule))),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SizedBox(width: 46, child: Text(_number(number), style: Typo.display(22, color: Signal.textMuted))),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(article.title, style: Typo.rowHeadline.fitting(article.title)),
              Romanized(article.title, style: Typo.body(13, height: 1.4, color: Signal.textMuted)),
              const SizedBox(height: 6),
              Text(meta, style: Typo.body(14, color: Signal.textMuted)),
            ]),
          ),
          const SizedBox(width: 12),
          Text('${article.knownPercent}%', semanticsLabel: 'You know ${article.knownPercent}% of the words',
              style: Typo.body(14, weight: 700)),
        ]),
      ),
    );
  }
}

/// The first sentence of a text (for one-line teasers).
String firstSentence(String text) {
  final match = RegExp(r'^.*?[.!?।](\s|$)').firstMatch(text.trim());
  return (match?.group(0) ?? text).trim();
}
