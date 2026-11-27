import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/widgets/error_view.dart';
import '../../core/widgets/snack.dart';
import '../../design/design.dart';
import '../feed/feed_controller.dart';
import '../feed/widgets/feed_empty_view.dart';
import '../feed/widgets/feed_list.dart';
import '../progress/progress_repository.dart';
import 'widgets/edition_header.dart';
import 'widgets/today_card.dart';

/// Edition tab: today's personalized stories with pull to refresh, infinite scroll and loading/empty/error states.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final feed = ref.watch(feedControllerProvider);
    final controller = ref.read(feedControllerProvider.notifier);
    return Scaffold(
      body: RefreshIndicator(
        color: Palette.ink,
        onRefresh: () {
          ref.invalidate(progressProvider);
          return refreshKeepingContent(context, controller.refresh,
              fallback: "Couldn't refresh your edition. Please try again.");
        },
        child: switch (feed) {
          AsyncData(:final value) when value.articles.isNotEmpty =>
            FeedList(state: value, onLoadMore: controller.loadMore, onRetryMore: controller.retryMore),
          AsyncData() => const _Frame(children: [FeedEmptyView(), TodayCard()]),
          AsyncError(:final error) => _Frame(children: [
              ErrorView(
                error: error,
                fallback: 'Could not load your edition.',
                onRetry: () => ref.invalidate(feedControllerProvider),
              ),
            ]),
          _ => const _Frame(children: [
              Padding(
                padding: EdgeInsets.only(top: 80),
                child: Center(child: CircularProgressIndicator(color: Palette.ink, strokeWidth: 2)),
              ),
            ]),
        },
      ),
    );
  }
}

/// The masthead over a loading, empty or error state; scrollable so pull to refresh works.
class _Frame extends StatelessWidget {
  const _Frame({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(Space.screenX, MediaQuery.paddingOf(context).top + 18, Space.screenX, Space.underNav),
      children: [const EditionHeader(), ...children],
    );
  }
}
