import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/labels.dart';
import '../../../core/widgets/hindi_text.dart';
import '../../../design/design.dart';
import '../../reader/reader_providers.dart';
import '../feed_article.dart';


/// "Politics · 3 min".
String storyLabel(FeedArticle a) =>
    [if (a.topic != null) capitalize(a.topic!), '${a.readingMinutes} min', ?sourcesLabel(a)].join(' · ');

/// "3 sources", "Read 1 of 3 sources", or null when only one source has the story.
String? sourcesLabel(FeedArticle a) => a.sources < 2
    ? null
    : a.openedVersions > 0 ? 'Read ${a.openedVersions} of ${a.sources} sources' : '${a.sources} sources';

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
      borderRadius: Corners.card,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onRead,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Row(children: [
              Expanded(child: Text(storyLabel(article), style: Typo.label.copyWith(color: Signal.textOnPaperMuted))),
              if (article.cefrEstimate != null) Text(article.cefrEstimate!, style: Typo.label.copyWith(color: Signal.textOnPaperMuted)),
            ]),
            const SizedBox(height: 10),
            HindiText(article.title, sentence: true, style: Typo.leadHeadline.copyWith(color: Signal.textOnPaper)),
            ScriptLine(article.title, style: Typo.body(14, height: 1.4, color: Signal.textOnPaperMuted)),
            if (teaser.isNotEmpty) ...[
              const SizedBox(height: 10),
              HindiText(teaser, sentence: true, key: const Key('lead-teaser'), maxLines: 3, overflow: TextOverflow.ellipsis,
                  style: Typo.body(16, height: 1.45, color: Signal.textOnPaperSoft)),
            ],
            const SizedBox(height: 18),
            Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(knownLine(article), style: Typo.body(13, color: Signal.textOnPaperSoft)),
                  const SizedBox(height: 8),
                  KnownBar(knownPercent: article.knownPercent),
                ]),
              ),
              const SizedBox(width: 18),
              SizedBox(
                width: 104,
                child: InkButton(key: const Key('read-lead'), label: 'Read', onPressed: onRead),
              ),
            ]),
          ]),
        ),
      ),
    );
  }

  static String knownLine(FeedArticle a) =>
      '${a.knownPercent}% known${a.newWordCount > 0 ? ' · ${a.newWordCount} new words' : ''}';
}

/// A story: headline and meta ("Cities · 4 min · 4 new words"), known % on the right.
class StoryRow extends StatelessWidget {
  const StoryRow({super.key, required this.article, required this.onTap});

  final FeedArticle article;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final meta = [
      if (article.topic != null) capitalize(article.topic!),
      '${article.readingMinutes} min',
      if (article.newWordCount > 0) '${article.newWordCount} new ${article.newWordCount == 1 ? 'word' : 'words'}',
      ?sourcesLabel(article),
    ].join(' · ');
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: Space.rowY + 2),
        decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Signal.rule))),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              HindiText(article.title, sentence: true, style: Typo.rowHeadline),
              ScriptLine(article.title, style: Typo.body(13, height: 1.4, color: Signal.textMuted)),
              const SizedBox(height: 6),
              Text(meta, style: Typo.body(14, color: Signal.textMuted)),
            ]),
          ),
          const SizedBox(width: 12),
          Text('${article.knownPercent}% known', semanticsLabel: 'You know ${article.knownPercent}% of the words',
              style: Typo.body(13, color: Signal.textMuted)),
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
