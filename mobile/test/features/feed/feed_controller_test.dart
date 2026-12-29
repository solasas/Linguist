import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/features/feed/feed_controller.dart';
import 'package:linguist/features/feed/feed_repository.dart';
import 'package:linguist/features/onboarding/profile_repository.dart';

import '../../app_harness.dart';
import '../../fakes.dart';

void main() {
  ProviderContainer container(FakeFeedRepository feed, {FakeProfileRepository? profiles}) {
    final c = ProviderContainer(overrides: [
      profileRepositoryProvider.overrideWithValue(profiles ?? FakeProfileRepository(stored: learner)),
      feedRepositoryProvider.overrideWithValue(feed),
    ]);
    addTearDown(c.dispose);
    return c;
  }

  test('loads the first page in the learner\'s target language', () async {
    final feed = FakeFeedRepository(total: 25);
    final c = container(feed);
    final state = await c.read(feedControllerProvider.future);
    expect(state.articles, hasLength(20));
    expect(state.hasMore, isTrue);
    expect(feed.requests, ['de:0']);
  });

  test('loadMore appends pages until the end', () async {
    final feed = FakeFeedRepository(total: 25);
    final c = container(feed);
    await c.read(feedControllerProvider.future);
    final controller = c.read(feedControllerProvider.notifier);

    await controller.loadMore();
    var state = c.read(feedControllerProvider).value!;
    expect(state.articles.map((a) => a.id), List.generate(25, (i) => i + 1));
    expect(state.hasMore, isFalse);

    await controller.loadMore(); // at the end: no request
    expect(feed.requests, ['de:0', 'de:1']);
    state = c.read(feedControllerProvider).value!;
    expect(state.articles, hasLength(25));
  });

  test('a failed page keeps the list and can be retried', () async {
    final feed = FakeFeedRepository(total: 30, failPages: {1});
    final c = container(feed);
    await c.read(feedControllerProvider.future);
    final controller = c.read(feedControllerProvider.notifier);

    await controller.loadMore();
    var state = c.read(feedControllerProvider).value!;
    expect(state.loadMoreError, isNotNull);
    expect(state.articles, hasLength(20));

    await controller.loadMore(); // stays put until the learner retries
    expect(feed.requests, ['de:0', 'de:1']);

    await controller.retryMore();
    state = c.read(feedControllerProvider).value!;
    expect(state.loadMoreError, isNull);
    expect(state.articles, hasLength(30));
  });

  test('refresh starts again from the first page', () async {
    final feed = FakeFeedRepository(total: 25);
    final c = container(feed);
    await c.read(feedControllerProvider.future);
    await c.read(feedControllerProvider.notifier).loadMore();

    feed.total = 3;
    await c.read(feedControllerProvider.notifier).refresh();
    expect(c.read(feedControllerProvider).value!.articles, hasLength(3));
    expect(feed.requests.last, 'de:0');
  });

  test('an opened article leaves the feed, and the pages already shown stay', () async {
    final feed = FakeFeedRepository(total: 50);
    final c = container(feed);
    await c.read(feedControllerProvider.future);
    final controller = c.read(feedControllerProvider.notifier);
    await controller.loadMore();

    feed.opened.add(5);
    await controller.articleOpened();
    var state = c.read(feedControllerProvider).value!;
    expect(state.articles.map((a) => a.id), [for (var i = 1; i <= 41; i++) if (i != 5) i]);

    await controller.loadMore(); // no story is skipped on the next page
    state = c.read(feedControllerProvider).value!;
    expect(state.articles, hasLength(49));
    expect(state.hasMore, isFalse);
  });

  test('a page loading while an article is opened is kept', () async {
    final feed = FakeFeedRepository(total: 50);
    final c = container(feed);
    await c.read(feedControllerProvider.future);
    final controller = c.read(feedControllerProvider.notifier);
    feed.opened.add(1);
    await Future.wait([controller.articleOpened(), controller.loadMore()]);
    final state = c.read(feedControllerProvider).value!;
    expect(state.articles.map((a) => a.id), [for (var i = 2; i <= 41; i++) i]);
    expect(state.loadingMore, isFalse);
  });

  test('when that reload fails the list stays as it was', () async {
    final feed = FakeFeedRepository(total: 5);
    final c = container(feed);
    await c.read(feedControllerProvider.future);
    feed.alwaysFail = Exception('offline');
    await c.read(feedControllerProvider.notifier).articleOpened();
    expect(c.read(feedControllerProvider).value!.articles, hasLength(5));
    expect(c.read(feedControllerProvider).hasError, isFalse);
  });

  test('no profile yet means an empty feed without requests', () async {
    final feed = FakeFeedRepository(total: 5);
    final c = container(feed, profiles: FakeProfileRepository());
    expect((await c.read(feedControllerProvider.future)).articles, isEmpty);
    expect(feed.requests, isEmpty);
  });
}
