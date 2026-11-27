import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/core/api_client.dart';
import 'package:linguist/features/feed/feed_article.dart';

import '../../app_harness.dart';
import '../../fakes.dart';

/// First request waits until [release] completes; later ones answer normally.
class SlowFeed extends FakeFeedRepository {
  SlowFeed() : super(total: 1);

  final release = Completer<void>();

  @override
  Future<FeedPageResult> page({required String language, required int page, int limit = 20}) async {
    await release.future;
    return super.page(language: language, page: page, limit: limit);
  }
}

class FailingFeed extends FakeFeedRepository {
  FailingFeed() : super(total: 2);

  bool fail = true;

  @override
  Future<FeedPageResult> page({required String language, required int page, int limit = 20}) async {
    if (fail) throw ApiException(status: 503, title: 'Service Unavailable', detail: 'Backend is down');
    return super.page(language: language, page: page, limit: limit);
  }
}

void main() {
  Future<void> start(WidgetTester tester, FakeFeedRepository feed) async {
    await tester.pumpWidget(app(profiles: FakeProfileRepository(stored: learner), feed: feed));
    await tester.pumpAndSettle();
  }

  testWidgets('the lead story shows title, source, minutes, level and teaser; the rest are numbered', (tester) async {
    await start(tester, FakeFeedRepository(total: 2));
    expect(find.text('Article 1'), findsOneWidget);
    expect(find.text('01 — LEAD STORY'), findsOneWidget);
    expect(find.text('TAGESSCHAU · 3 MIN · B1'), findsWidgets);
    expect(find.text('First sentence of article 1.'), findsOneWidget);
    await tester.scrollUntilVisible(find.byKey(const Key('article-2')), 300,
        scrollable: find.descendant(of: find.byKey(const Key('feed-list')), matching: find.byType(Scrollable)));
    expect(find.text('ALSO IN YOUR EDITION'), findsOneWidget);
    expect(find.text('02'), findsOneWidget);
    expect(find.text('Article 2'), findsOneWidget);
  });

  testWidgets('the masthead greets the learner and shows the streak and today\'s card', (tester) async {
    await start(tester, FakeFeedRepository(total: 1));
    expect(find.textContaining('Your edition', findRichText: true), findsOneWidget);
    expect(find.text('4 DAYS'), findsOneWidget);
    expect(find.textContaining('GERMAN · B1 SELF-REPORTED'), findsOneWidget);
    expect(find.byKey(const Key('today-card')), findsOneWidget);
  });

  testWidgets('shows a spinner while loading', (tester) async {
    final feed = SlowFeed();
    await tester.pumpWidget(app(profiles: FakeProfileRepository(stored: learner), feed: feed));
    await tester.pump();
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    feed.release.complete();
    await tester.pumpAndSettle();
    expect(find.text('Article 1'), findsOneWidget);
  });

  testWidgets('empty feed says so and refreshes on pull', (tester) async {
    final feed = FakeFeedRepository();
    await start(tester, feed);
    expect(find.textContaining('No new articles'), findsOneWidget);

    feed.total = 1;
    await tester.fling(find.textContaining('No new articles'), const Offset(0, 400), 1000);
    await tester.pumpAndSettle();
    expect(find.text('Article 1'), findsOneWidget);
    expect(feed.requests, ['de:0', 'de:0']);
  });

  testWidgets('error state shows the backend message and retries', (tester) async {
    final feed = FailingFeed();
    await start(tester, feed);
    expect(find.text('Backend is down'), findsOneWidget);

    feed.fail = false;
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(find.text('Article 1'), findsOneWidget);
  });

  testWidgets('scrolling to the end loads the next page', (tester) async {
    final feed = FakeFeedRepository(total: 30);
    await start(tester, feed);
    expect(feed.requests, ['de:0']);

    await tester.scrollUntilVisible(find.byKey(const Key('article-30')), 500,
        scrollable: find.descendant(of: find.byKey(const Key('feed-list')), matching: find.byType(Scrollable)));
    await tester.pumpAndSettle();
    expect(feed.requests, ['de:0', 'de:1']);
    expect(find.byKey(const Key('article-30')), findsOneWidget);
  });
}
