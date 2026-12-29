import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/api/export.dart';
import 'package:linguist/core/api_client.dart';
import 'package:linguist/features/reader/reader_repository.dart';

/// Records requests and answers like the backend's reader, vocabulary and lesson endpoints.
class _Backend implements HttpClientAdapter {
  final requests = <String>[];
  final bodies = <Object?>[];

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    final call = '${options.method} ${options.path}';
    requests.add(call);
    bodies.add(options.data);
    final Object body = switch (call) {
      'GET /api/articles/1' => {
          'id': 1, 'title': 'Bahn', 'language': 'de', 'source': {'id': 3, 'name': 'Tagesschau'},
          'cefrEstimate': 'B1', 'readingMinutes': 3, 'sentences': [{'id': 11, 'position': 0, 'text': 'Die Bahn.'}, {'id': 12}],
        },
      'POST /api/articles/1/word' => {
          'lemma': 'Bahn', 'partOfSpeech': 'noun', 'gender': 'feminine', 'meaningInContext': 'railway',
          'otherMeanings': ['track'], 'example': {'sentence': 'Ich fahre Bahn.', 'translation': 'I go by train.'},
          'cefrLevel': 'A1',
        },
      'POST /api/articles/1/explain-sentence' => {
          'translation': 'The railway.', 'explanation': 'Short.', 'keyWords': [], 'grammarNote': null,
        },
      'GET /api/articles/1/versions' => {
          'versions': [{'id': 2, 'title': 'Leicht', 'source': 'DW', 'knownPercent': 92, 'opened': false}, {'id': 3}],
        },
      'GET /api/articles/1/summary' => {'summary': 'S', 'simplifiedVersion': 'V'},
      'POST /api/vocabulary' => {'id': 9, 'vocabularyItemId': 4, 'lemma': 'bahn', 'partOfSpeech': 'NOUN'},
      _ => {'title': 'Resource not found', 'status': 404, 'detail': 'Article 2 not found'},
    };
    final status = body is Map && body['status'] == 404 ? 404 : 200;
    return ResponseBody.fromString(jsonEncode(body), status,
        headers: {Headers.contentTypeHeader: [Headers.jsonContentType]});
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  late _Backend backend;
  late ApiReaderRepository repository;

  setUp(() {
    backend = _Backend();
    repository = ApiReaderRepository(Dio()..httpClientAdapter = backend);
  });

  test('versions come easiest first; entries without a title are skipped', () async {
    final versions = await repository.versions(1);
    expect(versions.map((v) => (v.id, v.source, v.knownPercent)), [(2, 'DW', 92)]);
    await expectLater(repository.versions(2), throwsA(isA<ApiException>()));
  });

  test('article keeps sentences that have id and text', () async {
    final article = await repository.article(1);
    expect(article.language, 'de');
    expect(article.source, 'Tagesschau');
    expect(article.readingMinutes, 3);
    expect(article.sentences.map((s) => s.id), [11]);
  });

  test('word, explanation and summary use the generated request and response models', () async {
    final meaning = await repository.word(1, 11, 'Bahn');
    expect(meaning.meaningInContext, 'railway');
    expect(meaning.example.translation, 'I go by train.');
    expect(backend.bodies.last, {'surfaceForm': 'Bahn', 'sentenceId': 11, 'easierKey': null});

    final explanation = await repository.explainSentence(1, 11);
    expect(explanation.translation, 'The railway.');
    expect(explanation.grammarNote, isNull);
    expect(backend.bodies.last, {'sentenceId': 11});

    expect((await repository.summary(1)).simplifiedVersion, 'V');
  });

  test('save word', () async {
    final saved = await repository.saveWord(
        const SaveWordRequest(sourceContentItemId: 1, sentenceId: 11, surfaceForm: 'Bahn', lemma: 'Bahn'));
    expect(saved.vocabularyItemId, 4);
    expect(backend.bodies.last,
        {'sourceContentItemId': 1, 'sentenceId': 11, 'surfaceForm': 'Bahn', 'vocabularyItemId': null, 'lemma': 'Bahn',
          'easierKey': null});
    expect(backend.requests, ['POST /api/vocabulary']);
  });

  test('errors become ApiException', () async {
    await expectLater(repository.article(2), throwsA(isA<ApiException>().having((e) => e.status, 'status', 404)));
  });
}
