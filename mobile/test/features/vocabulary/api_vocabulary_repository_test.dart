import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/features/vocabulary/vocab_word.dart';
import 'package:linguist/features/vocabulary/vocabulary_repository.dart';

class _Backend implements HttpClientAdapter {
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    requests.add(options);
    final body = options.method == 'GET'
        ? {
            'dueCount': 1,
            'words': [
              {
                'id': 7, 'vocabularyItemId': 3, 'language': 'de', 'lemma': 'preis', 'partOfSpeech': 'NOUN',
                'surfaceForm': 'Preise', 'sentence': 'Die Preise steigen.', 'due': true,
                'dueAt': '2026-11-27T10:00:00Z',
                'meaning': {
                  'lemma': 'Preis', 'partOfSpeech': 'noun', 'gender': 'masculine', 'meaningInContext': 'price',
                  'otherMeanings': ['prize'], 'example': {'sentence': 'Der Preis.', 'translation': 'The price.'},
                  'cefrLevel': 'A2',
                },
              },
              {'id': 8, 'lemma': 'ticket', 'meaning': null, 'meaningText': 'ticket (lesson)'},
              {'lemma': 'no id: skipped'},
            ],
          }
        : {'id': 7, 'grade': 4, 'intervalDays': 6};
    return ResponseBody.fromString(jsonEncode(body), 200,
        headers: {Headers.contentTypeHeader: [Headers.jsonContentType]});
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  test('list sends the status and parses words with their cached meaning', () async {
    final backend = _Backend();
    final repo = ApiVocabularyRepository(Dio()..httpClientAdapter = backend);

    final list = await repo.list(dueOnly: true);
    expect(backend.requests.single.queryParameters, {'status': 'DUE'});
    expect(list.dueCount, 1);
    expect(list.words.map((w) => w.id), [7, 8]);
    final preis = list.words.first;
    expect(preis.headword, 'Preis'); // the reader's dictionary form
    expect(preis.surfaceForm, 'Preise');
    expect(preis.meaning!.example.translation, 'The price.');
    expect(list.words.last.meaning, isNull);
    expect(list.words.last.shortMeaning, 'ticket (lesson)');
    expect(list.words.last.headword, 'ticket');

    await repo.list();
    expect(backend.requests.last.queryParameters, {'status': 'ALL'});
  });

  test('review posts the SM-2 grade of the button', () async {
    final backend = _Backend();
    final repo = ApiVocabularyRepository(Dio()..httpClientAdapter = backend);
    await repo.review(7, ReviewGrade.good);
    expect(backend.requests.single.path, '/api/vocabulary/7/review');
    expect(backend.requests.single.data, {'grade': 4});
    expect(ReviewGrade.values.map((g) => g.grade), [1, 3, 4, 5]);
  });
}
