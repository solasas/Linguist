import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/saved_words.dart';
import '../../../design/design.dart';
import '../feed_article.dart';

String articleMeta(FeedArticle a) =>
    [if (a.source.isNotEmpty) a.source, '${a.readingMinutes} min', ?a.cefrEstimate].join(' · ').toUpperCase();

/// The lead story: "01 — LEAD STORY", source · minutes · level, a big serif headline and the teaser.
class LeadStory extends ConsumerWidget {
  const LeadStory({super.key, required this.article, this.onTap});

  final FeedArticle article;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final saved = ref.watch(savedWordFormsProvider);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            const Kicker('01 — Lead story', color: Palette.vermilionText),
            const SizedBox(width: 12),
            Expanded(
              child: Text(articleMeta(article), textAlign: TextAlign.end, overflow: TextOverflow.ellipsis,
                  style: Typo.kicker.copyWith(color: Palette.inkMuted, fontWeight: FontWeight.w500)),
            ),
          ]),
          const SizedBox(height: 12),
          Text.rich(markSavedWords(article.title, saved), style: Typo.headlineL.copyWith(fontSize: 42)),
          if (article.teaser.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(article.teaser, maxLines: 3, overflow: TextOverflow.ellipsis, style: Typo.body.copyWith(fontSize: 17)),
          ],
        ]),
      ),
    );
  }
}

/// A numbered story in "Also in your edition".
class ArticleCard extends ConsumerWidget {
  const ArticleCard({super.key, required this.article, required this.number, this.onTap});

  final FeedArticle article;
  final int number;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final saved = ref.watch(savedWordFormsProvider);
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Palette.rule))),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SizedBox(
            width: 50,
            child: Text(number.toString().padLeft(2, '0'),
                style: Typo.headlineM.copyWith(color: Palette.vermilionText, fontSize: 40)),
          ),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text.rich(markSavedWords(article.title, saved), style: Typo.headlineS),
              const SizedBox(height: 6),
              Text(articleMeta(article), style: Typo.micro.copyWith(fontSize: 11, letterSpacing: 1.6)),
            ]),
          ),
        ]),
      ),
    );
  }
}
