import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/widgets/error_view.dart';
import '../../core/widgets/snack.dart';
import '../../design/design.dart';
import '../feed/feed_controller.dart';
import '../feed/widgets/feed_empty_view.dart';
import '../feed/widgets/feed_list.dart';
import '../progress/progress_repository.dart';
import 'greeting.dart';
import 'widgets/today_header.dart';

/// Today tab: greeting, today's figures and the personalized stories, with pull to refresh and paging.
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  bool _visible = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Tickers stop when another tab or page covers this one: the learner has moved on, so the greeting is over.
    final visible = TickerMode.valuesOf(context).enabled;
    if (_visible && !visible) {
      final greeting = ref.read(greetingProvider.notifier);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) greeting.dismiss();
      });
    }
    _visible = visible;
  }

  @override
  Widget build(BuildContext context) {
    final feed = ref.watch(feedControllerProvider);
    final controller = ref.read(feedControllerProvider.notifier);
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          onRefresh: () {
            ref.invalidate(progressProvider);
            final greeting = ref.read(greetingProvider.notifier);
            return refreshKeepingContent(context, controller.refresh,
                fallback: "Couldn't refresh your stories. Please try again.").whenComplete(greeting.dismiss);
          },
          child: switch (feed) {
            AsyncData(:final value) when value.articles.isNotEmpty =>
              FeedList(state: value, onLoadMore: controller.loadMore, onRetryMore: controller.retryMore),
            AsyncData() => const _Frame(child: FeedEmptyView()),
            AsyncError(:final error) => _Frame(
                child: ErrorView(
                  error: error,
                  fallback: 'Could not load your stories.',
                  onRetry: () => ref.invalidate(feedControllerProvider),
                ),
              ),
            _ => const _Frame(
                child: Padding(padding: EdgeInsets.only(top: 60), child: Center(child: CircularProgressIndicator(strokeWidth: 2))),
              ),
          },
        ),
      ),
    );
  }
}

/// The header over a loading, empty or error state; scrollable so pull to refresh works.
class _Frame extends StatelessWidget {
  const _Frame({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(Space.screen, 16, Space.screen, 24),
        children: [const TodayHeader(), child],
      );
}
