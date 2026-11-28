import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../design/design.dart';
import '../../home/widgets/today_header.dart';
import '../feed_controller.dart';
import 'article_card.dart';
import 'feed_footer.dart';

/// Today: header, the lead story card, then numbered story rows; asks for the next page near the end.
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
    final showFooter = state.hasMore || state.loadMoreError != null;
    const fixed = 3; // header, label, lead
    return NotificationListener<ScrollNotification>(
      onNotification: _onScroll,
      child: ListView.builder(
        key: const Key('feed-list'),
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(Space.screen, 16, Space.screen, 24),
        itemCount: fixed + articles.length - 1 + (showFooter ? 1 : 0),
        itemBuilder: (context, i) {
          switch (i) {
            case 0:
              return const TodayHeader();
            case 1:
              return const Padding(
                padding: EdgeInsets.only(top: 26, bottom: 12),
                child: Label("Today's stories · picked for your level"),
              );
            case 2:
              final lead = articles.first;
              return LeadStoryCard(key: Key('article-${lead.id}'), article: lead, onRead: () => _open(lead.id));
          }
          final index = i - fixed + 1;
          if (index < articles.length) {
            final a = articles[index];
            return StoryRow(key: Key('article-${a.id}'), article: a, number: index + 1, onTap: () => _open(a.id));
          }
          return FeedFooter(failed: state.loadMoreError != null, onRetry: widget.onRetryMore);
        },
      ),
    );
  }
}
