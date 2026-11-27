import 'package:flutter/material.dart';

import '../../feed/widgets/cefr_badge.dart';
import '../reader_article.dart';

class ArticleHeader extends StatelessWidget {
  const ArticleHeader({super.key, required this.article});

  final ReaderArticle article;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(article.title, style: text.headlineSmall),
          const SizedBox(height: 8),
          Row(children: [
            if (article.cefrEstimate != null) ...[CefrBadge(level: article.cefrEstimate!), const SizedBox(width: 8)],
            Expanded(child: Text(article.source, style: text.bodySmall)),
          ]),
          const SizedBox(height: 4),
          Text('Tap a word for its meaning · long-press a sentence for an explanation', style: text.bodySmall),
        ],
      ),
    );
  }
}
