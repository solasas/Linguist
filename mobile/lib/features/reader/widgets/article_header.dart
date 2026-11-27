import 'package:flutter/material.dart';

import '../../../design/design.dart';
import '../reader_article.dart';

/// Kicker (source · level), serif headline, rule, and links to the summary and the tutor.
class ArticleHeader extends StatelessWidget {
  const ArticleHeader({super.key, required this.article, required this.onSummary, required this.onDiscuss});

  final ReaderArticle article;
  final VoidCallback onSummary;
  final VoidCallback onDiscuss;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Kicker([article.source, ?article.cefrEstimate].join(' · '), color: Palette.vermilionText),
          const SizedBox(height: 10),
          Text(article.title, style: Typo.headlineL.copyWith(fontSize: 42)),
          const SizedBox(height: 16),
          Container(height: 1.5, color: Palette.ruleStrong),
          Row(children: [
            _Link(key: const Key('summary'), label: 'Summary', icon: Icons.short_text, onTap: onSummary),
            const SizedBox(width: 6),
            _Link(key: const Key('discuss-article-action'), label: 'Discuss', icon: Icons.forum_outlined, onTap: onDiscuss),
          ]),
          Text('Tap a word for its meaning · hold a sentence to explain it'.toUpperCase(), style: Typo.micro.copyWith(fontSize: 9.5)),
        ],
      ),
    );
  }
}

class _Link extends StatelessWidget {
  const _Link({super.key, required this.label, required this.icon, required this.onTap});

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onTap,
      style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 6), minimumSize: const Size(44, 44)),
      icon: Icon(icon, size: 18, color: Palette.ink),
      label: Text(label.toUpperCase(), style: Typo.kicker),
    );
  }
}
