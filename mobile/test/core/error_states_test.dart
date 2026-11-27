import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/core/api_client.dart';
import 'package:linguist/features/reader/reader_article.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show AuthRetryableFetchException;

import '../app_harness.dart';
import '../fakes.dart';
import '../reader_fakes.dart';
import '../vocabulary_fakes.dart';

/// Loading, empty, error and offline states across the app: no raw exception text ever reaches the learner.
void main() {
  final offline = ApiException(status: 0, title: 'Offline', detail: ApiException.offlineMessage, isOffline: true);

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  testWidgets('sign-in without a connection shows an offline message, not the client error', (tester) async {
    final auth = FakeAuthRepository(signedIn: false)
      ..signInError = AuthRetryableFetchException(message: 'ClientException: Connection refused, errno = 61');
    await tester.pumpWidget(app(auth: auth));
    await tester.pumpAndSettle();
    await tap(tester, find.byKey(const Key('open-sign-in')));
    await tester.enterText(find.byType(TextField).first, 'a@b.test');
    await tester.enterText(find.byType(TextField).last, 'secret123');
    await tap(tester, find.byKey(const Key('email-submit')));
    expect(find.text(ApiException.offlineMessage), findsOneWidget);
    expect(find.textContaining('ClientException'), findsNothing);
  });

  testWidgets('a failed start-up offers retry and sign out', (tester) async {
    final auth = FakeAuthRepository();
    final profiles = FakeProfileRepository(stored: learner, fetchError: offline);
    await tester.pumpWidget(app(auth: auth, profiles: profiles));
    await tester.pumpAndSettle();
    expect(find.text(ApiException.offlineMessage), findsOneWidget);
    expect(find.byIcon(Icons.wifi_off), findsOneWidget);

    profiles.fetchError = null;
    await tap(tester, find.text('Retry'));
    expect(find.byKey(const Key('edition-title')), findsOneWidget);
  });

  testWidgets('start-up sign out leaves a stuck session', (tester) async {
    final auth = FakeAuthRepository();
    await tester.pumpWidget(app(auth: auth, profiles: FakeProfileRepository(stored: learner,
        fetchError: ApiException(status: 401, title: 'Unauthorized', detail: 'Your session has expired. Please sign in again.'))));
    await tester.pumpAndSettle();
    await tap(tester, find.byKey(const Key('startup-sign-out')));
    expect(find.byKey(const Key('open-sign-in')), findsOneWidget);
  });

  testWidgets('a failed feed refresh keeps the articles and explains in a snack bar', (tester) async {
    final feed = FakeFeedRepository(total: 2);
    await tester.pumpWidget(app(profiles: FakeProfileRepository(stored: learner), feed: feed));
    await tester.pumpAndSettle();
    feed.alwaysFail = offline;
    await tester.fling(find.text('Article 1'), const Offset(0, 400), 1000);
    await tester.pumpAndSettle();
    expect(find.text('Article 1'), findsOneWidget);
    expect(find.descendant(of: find.byType(SnackBar), matching: find.text(ApiException.offlineMessage)), findsOneWidget);
  });

  testWidgets('the first feed load offline shows the offline view', (tester) async {
    await tester.pumpWidget(app(profiles: FakeProfileRepository(stored: learner),
        feed: FakeFeedRepository(total: 2)..alwaysFail = offline));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.wifi_off), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
  });

  testWidgets('an unexpected error shows the screen\'s fallback text', (tester) async {
    await tester.pumpWidget(app(profiles: FakeProfileRepository(stored: learner),
        feed: FakeFeedRepository(total: 2)..alwaysFail = StateError('Bad state: type null is not a subtype')));
    await tester.pumpAndSettle();
    expect(find.text('Could not load your edition.'), findsOneWidget);
    expect(find.textContaining('Bad state'), findsNothing);
  });

  testWidgets('a failed vocabulary refresh keeps the words', (tester) async {
    final vocabulary = FakeVocabularyRepository();
    await tester.pumpWidget(app(profiles: FakeProfileRepository(stored: learner), vocabulary: vocabulary));
    await tester.pumpAndSettle();
    await tap(tester, find.byKey(const Key('nav-vocabulary')));
    vocabulary.failList = true;
    await tester.fling(find.text('Preis'), const Offset(0, 400), 1000);
    await tester.pumpAndSettle();
    expect(find.text('Preis'), findsOneWidget);
    expect(find.byType(SnackBar), findsOneWidget);
  });

  testWidgets('read-aloud without a speech engine explains instead of failing silently', (tester) async {
    final speech = FakeSpeech()..unavailable = true;
    await tester.pumpWidget(app(profiles: FakeProfileRepository(stored: learner), feed: FakeFeedRepository(total: 1),
        speech: speech));
    await tester.pumpAndSettle();
    await tap(tester, find.byKey(const Key('article-1')));
    await tap(tester, find.byKey(const Key('play')));
    expect(find.text("Read-aloud isn't available on this device."), findsOneWidget);
    expect(find.textContaining('PlatformException'), findsNothing);
  });

  testWidgets('an article without text says so', (tester) async {
    final reader = FakeReaderRepository()
      ..articleToReturn = const ReaderArticle(id: 1, title: 'Leer', language: 'de', source: 'Test', sentences: []);
    await tester.pumpWidget(app(profiles: FakeProfileRepository(stored: learner), feed: FakeFeedRepository(total: 1),
        reader: reader));
    await tester.pumpAndSettle();
    await tap(tester, find.byKey(const Key('article-1')));
    expect(find.byKey(const Key('reader-empty')), findsOneWidget);
  });
}
