import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/api/export.dart';
import 'package:linguist/features/feed/feed_article.dart';
import 'package:linguist/features/feed/widgets/article_card.dart';
import 'package:linguist/features/reader/widgets/story_ladder.dart';

import '../../app_harness.dart';
import '../../fakes.dart';
import '../../reader_fakes.dart';

StoryVersion version(int id, String source, int known, {bool opened = false}) => StoryVersion(
    id: id, title: 'Headline of $source', source: source, knownPercent: known, newWordCount: 100 - known,
    readingMinutes: 3, opened: opened);

void main() {
  final three = [version(2, 'DW', 92), version(1, 'Tagesschau', 85, opened: true), version(3, 'Spiegel', 74)];

  Future<FakeReaderRepository> openReader(WidgetTester tester, List<StoryVersion> versions, {bool fail = false}) async {
    final reader = FakeReaderRepository()
      ..storyVersions = versions
      ..failVersions = fail;
    await tester.pumpWidget(app(
      profiles: FakeProfileRepository(stored: learner),
      feed: FakeFeedRepository(total: 1),
      reader: reader,
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('article-1')));
    await tester.pumpAndSettle();
    return reader;
  }

  Future<void> scrollTo(WidgetTester tester, Finder finder) => tester.scrollUntilVisible(finder, 200,
      scrollable: find.descendant(of: find.byKey(const Key('reader-list')), matching: find.byType(Scrollable)));

  testWidgets('the end of a story lists the other versions and marks the next, harder one', (tester) async {
    await openReader(tester, three);
    await scrollTo(tester, find.byKey(const Key('version-3')));
    expect(find.text('Same story, other sources'), findsOneWidget);
    expect(find.text('Headline of Spiegel'), findsOneWidget);
    expect(find.text('74% known · 26 new words · 3 min'), findsOneWidget);
    expect(find.descendant(of: find.byKey(const Key('version-3')), matching: find.text('Next')), findsOneWidget);
    expect(find.descendant(of: find.byKey(const Key('version-1')), matching: find.text("You're here")), findsOneWidget);
  });

  testWidgets('opening a version replaces this one, so Back returns to the feed', (tester) async {
    final reader = await openReader(tester, three);
    await scrollTo(tester, find.byKey(const Key('version-3')));
    await tester.ensureVisible(find.byKey(const Key('version-3')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('version-3')));
    await tester.pumpAndSettle();
    expect(reader.calls, contains('article 3'));
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('feed-list')), findsOneWidget);
  });

  testWidgets('the top names the easiest source and opens the list', (tester) async {
    final reader = await openReader(tester, three);
    expect(find.text('In 3 sources. Easiest for you: DW'), findsOneWidget);
    await tester.tap(find.byKey(const Key('versions')));
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(of: find.byType(BottomSheet), matching: find.byKey(const Key('version-2'))));
    await tester.pumpAndSettle();
    expect(reader.calls, contains('article 2'));
    expect(find.byType(BottomSheet), findsNothing);
  });

  testWidgets('a story only one source has, or a failed request, shows no list', (tester) async {
    await openReader(tester, const [], fail: true);
    expect(find.byKey(const Key('versions')), findsNothing);
    await scrollTo(tester, find.byKey(const Key('start-lesson')));
    expect(find.text('Same story, other sources'), findsNothing);
  });

  test('next is the first harder version not opened yet', () {
    expect(nextVersion(three, 2)?.id, 3); // Tagesschau is already read
    expect(nextVersion(three, 3), isNull);
  });

  test('story cards say how many sources there are and how many were read', () {
    FeedArticle story(int sources, int opened) => FeedArticle(id: 1, title: 'T', source: 'DW', readingMinutes: 3,
        teaser: '', topic: 'politics', sources: sources, openedVersions: opened);
    expect(storyLabel(story(1, 0)), 'Politics · 3 min');
    expect(storyLabel(story(3, 0)), 'Politics · 3 min · 3 sources');
    expect(sourcesLabel(story(3, 1)), 'Read 1 of 3 sources');
  });
}
