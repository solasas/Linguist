import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/labels.dart';
import '../../core/widgets/error_view.dart';
import '../feed/feed_controller.dart';
import '../feed/widgets/feed_empty_view.dart';
import '../feed/widgets/feed_list.dart';
import '../onboarding/profile_repository.dart';

/// Home tab: the personalized feed with pull to refresh, infinite scroll and loading/empty/error states.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final feed = ref.watch(feedControllerProvider);
    final controller = ref.read(feedControllerProvider.notifier);
    final language = ref.watch(profileProvider).value?.targetLanguage;
    return Scaffold(
      appBar: AppBar(title: Text(language == null ? 'Your feed' : 'Your ${languageName(language)} feed')),
      body: RefreshIndicator(
        onRefresh: controller.refresh,
        child: switch (feed) {
          AsyncData(:final value) when value.articles.isEmpty => const FeedEmptyView(),
          AsyncData(:final value) =>
            FeedList(state: value, onLoadMore: controller.loadMore, onRetryMore: controller.retryMore),
          AsyncError(:final error) => ErrorView(
              error: error,
              fallback: 'Could not load your feed.',
              onRetry: () => ref.invalidate(feedControllerProvider),
            ),
          _ => const Center(child: CircularProgressIndicator()),
        },
      ),
    );
  }
}
