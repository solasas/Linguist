import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../onboarding/profile_repository.dart';
import 'feed_article.dart';
import 'feed_repository.dart';

class FeedState {
  const FeedState({
    required this.articles,
    required this.nextPage,
    required this.hasMore,
    this.loadingMore = false,
    this.loadMoreError,
  });

  final List<FeedArticle> articles;
  final int nextPage;
  final bool hasMore;
  final bool loadingMore;
  final Object? loadMoreError;

  FeedState copyWith({bool? loadingMore, Object? loadMoreError}) => FeedState(
        articles: articles,
        nextPage: nextPage,
        hasMore: hasMore,
        loadingMore: loadingMore ?? this.loadingMore,
        loadMoreError: loadMoreError,
      );
}

/// The learner's feed in their target language: first page on build, more pages with [loadMore].
class FeedController extends AsyncNotifier<FeedState> {
  @override
  Future<FeedState> build() async {
    final profile = await ref.watch(profileProvider.future);
    if (profile == null) return const FeedState(articles: [], nextPage: 0, hasMore: false);
    return _firstPage(profile.targetLanguage);
  }

  Future<FeedState> _firstPage(String language) async {
    final result = await ref.read(feedRepositoryProvider).page(language: language, page: 0);
    return FeedState(articles: result.articles, nextPage: 1, hasMore: result.hasMore);
  }

  /// Pull to refresh: reloads from the first page (opened articles drop out). If articles are already shown and
  /// the reload fails, they stay and the error is rethrown for the screen to report; otherwise the error is shown.
  Future<void> refresh() async {
    final profile = await ref.read(profileProvider.future);
    if (profile == null) return;
    final shown = state.value;
    final next = await AsyncValue.guard(() => _firstPage(profile.targetLanguage));
    if (next.hasError && shown != null && shown.articles.isNotEmpty) {
      throw next.error!;
    }
    state = next;
  }

  /// Appends the next page; does nothing while loading, at the end, or after an error until [retryMore].
  Future<void> loadMore() async {
    final current = state.value;
    if (current == null || !current.hasMore || current.loadingMore || current.loadMoreError != null) return;
    final profile = await ref.read(profileProvider.future);
    if (profile == null) return;
    state = AsyncData(current.copyWith(loadingMore: true));
    try {
      final result = await ref.read(feedRepositoryProvider)
          .page(language: profile.targetLanguage, page: current.nextPage);
      final known = {for (final a in current.articles) a.id};
      state = AsyncData(FeedState(
        articles: [...current.articles, ...result.articles.where((a) => !known.contains(a.id))],
        nextPage: current.nextPage + 1,
        hasMore: result.hasMore,
      ));
    } catch (e) {
      state = AsyncData(current.copyWith(loadingMore: false, loadMoreError: e));
    }
  }

  Future<void> retryMore() async {
    final current = state.value;
    if (current == null) return;
    state = AsyncData(current.copyWith(loadMoreError: null));
    await loadMore();
  }
}

final feedControllerProvider = AsyncNotifierProvider<FeedController, FeedState>(FeedController.new);
