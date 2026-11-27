import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../design/design.dart';
import '../../home/widgets/edition_header.dart';
import '../../home/widgets/today_card.dart';
import '../feed_controller.dart';
import 'article_card.dart';
import 'feed_footer.dart';

/// The edition: header, lead story, today's card, then numbered stories; asks for the next page near the end.
class FeedList extends StatefulWidget {
  const FeedList({super.key, required this.state, required this.onLoadMore, required this.onRetryMore});

  /// Distance from the bottom (pixels) at which the next page is requested.
  static const loadMoreThreshold = 400.0;

  final FeedState state;
  final VoidCallback onLoadMore;
  final VoidCallback onRetryMore;

  @override
  State<FeedList> createState() => _FeedListState();
}

class _FeedListState extends State<FeedList> {
  bool _onScroll(ScrollNotification n) {
    if (n.metrics.extentAfter < FeedList.loadMoreThreshold) widget.onLoadMore();
    return false;
  }

  void _open(int id) => context.push('/articles/$id');

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final articles = state.articles;
    final rest = articles.length - 1;
    final showFooter = state.hasMore || state.loadMoreError != null;
    // 0 header, 1 lead, 2 today card, 3 section label, then the rest, then the footer.
    const fixed = 4;
    return NotificationListener<ScrollNotification>(
      onNotification: _onScroll,
      child: ListView.builder(
        key: const Key('feed-list'),
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(Space.screenX, MediaQuery.paddingOf(context).top + 18, Space.screenX, Space.underNav),
        itemCount: fixed + rest + (showFooter ? 1 : 0),
        itemBuilder: (context, i) {
          switch (i) {
            case 0:
              return const EditionHeader();
            case 1:
              final lead = articles.first;
              return LeadStory(key: Key('article-${lead.id}'), article: lead, onTap: () => _open(lead.id));
            case 2:
              return const Padding(padding: EdgeInsets.only(top: 6, bottom: 28), child: TodayCard());
            case 3:
              return rest > 0 ? const SectionLabel('Also in your edition', ruleWidth: 1.5) : const SizedBox.shrink();
          }
          final index = i - fixed + 1;
          if (index < articles.length) {
            final a = articles[index];
            return ArticleCard(key: Key('article-${a.id}'), article: a, number: index + 1, onTap: () => _open(a.id));
          }
          return FeedFooter(failed: state.loadMoreError != null, onRetry: widget.onRetryMore);
        },
      ),
    );
  }
}
