import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../feed_controller.dart';
import 'article_card.dart';
import 'feed_footer.dart';

/// The article cards; asks for the next page when the learner nears the end.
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

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final showFooter = state.hasMore || state.loadMoreError != null;
    return NotificationListener<ScrollNotification>(
      onNotification: _onScroll,
      child: ListView.separated(
        key: const Key('feed-list'),
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(12),
        itemCount: state.articles.length + (showFooter ? 1 : 0),
        separatorBuilder: (_, _) => const SizedBox(height: 8),
        itemBuilder: (context, i) => i < state.articles.length
            ? ArticleCard(
                key: Key('article-${state.articles[i].id}'),
                article: state.articles[i],
                onTap: () => context.push('/articles/${state.articles[i].id}'),
              )
            : FeedFooter(failed: state.loadMoreError != null, onRetry: widget.onRetryMore),
      ),
    );
  }
}
