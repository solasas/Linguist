import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/api/export.dart';
import 'package:linguist/features/tutor/tutor_repository.dart';

class _Backend implements HttpClientAdapter {
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    requests.add(options);
    final body = options.path == '/api/conversations'
        ? {
            'id': 7, 'contentItemId': 1, 'articleTitle': 'Bahn', 'targetLanguage': 'de', 'cefrLevel': 'A2',
            'messages': [{'id': 1, 'role': 'TUTOR', 'text': 'Hallo!', 'followUp': 'Und du?', 'corrections': null}],
          }
        : {
            'learner': {'id': 2, 'role': 'LEARNER', 'text': 'Ich habe gefahren.', 'corrections': [
              {'original': 'habe gefahren', 'corrected': 'bin gefahren', 'explanation': 'sein', 'category': 'CONJUGATION'}]},
            'tutor': {'id': 3, 'role': 'TUTOR', 'text': 'Gut.', 'followUp': 'Wohin?'},
          };
    return ResponseBody.fromString(jsonEncode(body), 200,
        headers: {Headers.contentTypeHeader: [Headers.jsonContentType]});
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  test('start and send use the generated models', () async {
    final backend = _Backend();
    final repo = ApiTutorRepository(Dio()..httpClientAdapter = backend);

    final conversation = await repo.start(articleId: 1);
    expect(backend.requests.first.data, {'contentItemId': 1, 'focusCategory': null});
    expect(conversation.id, 7);
    expect(conversation.language, 'de');
    expect(conversation.messages.single.fromLearner, isFalse);
    expect(conversation.messages.single.spokenText, 'Hallo! Und du?');

    final (learner, tutor) = await repo.send(7, 'Ich habe gefahren.');
    expect(backend.requests.last.path, '/api/conversations/7/messages');
    expect(backend.requests.last.data, {'text': 'Ich habe gefahren.'});
    expect(learner.corrections.single.category, CorrectionCategory.conjugation);
    expect(tutor.followUp, 'Wohin?');

    await repo.start();
    expect(backend.requests.last.data, {'contentItemId': null, 'focusCategory': null});
    await repo.start(focus: 'WORD_ORDER');
    expect(backend.requests.last.data, {'contentItemId': null, 'focusCategory': 'WORD_ORDER'});
  });
}
