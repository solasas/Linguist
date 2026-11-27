import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/core/config.dart';
import 'package:linguist/features/feedback/feedback_repository.dart';

import '../../app_harness.dart';
import '../../fakes.dart';
import '../../feedback_fakes.dart';

class _Backend implements HttpClientAdapter {
  RequestOptions? last;

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    last = options;
    return ResponseBody.fromString(jsonEncode({'id': 1}), 201,
        headers: {Headers.contentTypeHeader: [Headers.jsonContentType]});
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  late FakeFeedbackRepository feedback;

  Future<void> openForm(WidgetTester tester) async {
    feedback = FakeFeedbackRepository();
    await tester.pumpWidget(app(profiles: FakeProfileRepository(stored: learner), feedback: feedback));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('nav-profile')));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('send-feedback')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('send-feedback')));
    await tester.pumpAndSettle();
  }

  bool sendEnabled(WidgetTester tester) =>
      tester.widget<ButtonStyleButton>(find.byKey(const Key('feedback-send'))).onPressed != null;

  testWidgets('feedback is sent from the Profile tab with its kind and where it came from', (tester) async {
    await openForm(tester);
    expect(find.text('Send feedback'), findsWidgets);
    expect(sendEnabled(tester), isFalse);

    await tester.tap(find.byKey(const Key('feedback-idea')));
    await tester.enterText(find.byKey(const Key('feedback-message')), '  A dark mode for night reading.  ');
    await tester.pumpAndSettle();
    expect(sendEnabled(tester), isTrue);
    await tester.tap(find.byKey(const Key('feedback-send')));
    await tester.pumpAndSettle();

    expect(feedback.sent.single, (kind: FeedbackKind.idea, message: 'A dark mode for night reading.', screen: 'profile'));
    expect(find.text('Thanks! Your feedback was sent.'), findsOneWidget);
    expect(find.byKey(const Key('send-feedback')), findsOneWidget); // back on the Profile tab
  });

  testWidgets('a rate-limited send shows the friendly 429 message and keeps the text', (tester) async {
    await openForm(tester);
    feedback.failNext = rateLimited;
    await tester.enterText(find.byKey(const Key('feedback-message')), 'Crash on start');
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('feedback-send')));
    await tester.pumpAndSettle();
    expect(find.text("You're going a bit fast. Please wait 20 seconds and try again."), findsOneWidget);
    expect(find.text('Crash on start'), findsOneWidget);

    await tester.tap(find.byKey(const Key('feedback-send')));
    await tester.pumpAndSettle();
    expect(feedback.sent.single.message, 'Crash on start');
  });

  test('the API request carries category, app version and platform', () async {
    final backend = _Backend();
    await ApiFeedbackRepository(Dio()..httpClientAdapter = backend)
        .send(kind: FeedbackKind.bug, message: 'Broken', screen: 'reader');
    final body = backend.last!.data as Map<String, dynamic>;
    expect(backend.last!.path, '/api/feedback');
    expect(body['category'], 'BUG');
    expect(body['message'], 'Broken');
    expect(body['screen'], 'reader');
    expect(body['appVersion'], AppConfig.appVersion);
    expect(body['platform'], isNotEmpty);
  });
}
