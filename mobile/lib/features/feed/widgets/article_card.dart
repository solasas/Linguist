import 'package:flutter/material.dart';

import '../feed_article.dart';
import 'cefr_badge.dart';

class ArticleCard extends StatelessWidget {
  const ArticleCard({super.key, required this.article, this.onTap});

  final FeedArticle article;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(article.title, style: text.titleMedium),
              const SizedBox(height: 8),
              Row(
                children: [
                  if (article.cefrEstimate != null) ...[CefrBadge(level: article.cefrEstimate!), const SizedBox(width: 8)],
                  Expanded(
                    child: Text('${article.source} · ${article.readingMinutes} min read',
                        style: text.bodySmall?.copyWith(color: muted), overflow: TextOverflow.ellipsis),
                  ),
                ],
              ),
              if (article.teaser.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(article.teaser, maxLines: 2, overflow: TextOverflow.ellipsis, style: text.bodyMedium),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
