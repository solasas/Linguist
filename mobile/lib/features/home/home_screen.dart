import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/labels.dart';
import '../../core/widgets/error_view.dart';
import '../../core/widgets/snack.dart';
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
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('open-tutor'),
        onPressed: () => context.push('/chat'),
        icon: const Icon(Icons.forum_outlined),
        label: const Text('Chat with tutor'),
      ),
      body: RefreshIndicator(
        onRefresh: () => refreshKeepingContent(context, controller.refresh,
            fallback: "Couldn't refresh your feed. Please try again."),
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
