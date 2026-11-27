import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/core/api_client.dart';
import 'package:linguist/features/feed/feed_repository.dart';

class _FeedBackend implements HttpClientAdapter {
  RequestOptions? last;
  int status = 200;

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    last = options;
    final body = status == 200
        ? {
            'items': [
              {'id': 7, 'title': 'Bahn wird teurer', 'source': 'Tagesschau', 'publishedAt': '2026-11-26T08:00:00Z',
               'cefrEstimate': 'B1', 'readingMinutes': 4, 'teaser': 'Die Bahn erhöht die Preise.'},
              {'title': 'no id: skipped'},
            ],
            'page': 0, 'limit': 20, 'hasMore': true,
          }
        : {'title': 'Bad Request', 'status': 400, 'detail': 'lang must be one of [fr, de]'};
    return ResponseBody.fromString(jsonEncode(body), status,
        headers: {Headers.contentTypeHeader: [Headers.jsonContentType]});
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  test('GET /api/feed with lang, limit and page, parsed with the generated models', () async {
    final backend = _FeedBackend();
    final repository = ApiFeedRepository(Dio()..httpClientAdapter = backend);

    final page = await repository.page(language: 'de', page: 2);

    expect(backend.last!.path, '/api/feed');
    expect(backend.last!.queryParameters, {'lang': 'de', 'limit': 20, 'page': 2});
    expect(page.hasMore, isTrue);
    expect(page.articles, hasLength(1));
    final article = page.articles.single;
    expect(article.id, 7);
    expect(article.source, 'Tagesschau');
    expect(article.cefrEstimate, 'B1');
    expect(article.readingMinutes, 4);
    expect(article.publishedAt, DateTime.utc(2026, 11, 26, 8));
  });

  test('errors become ApiException with the ProblemDetail text', () async {
    final backend = _FeedBackend()..status = 400;
    final repository = ApiFeedRepository(Dio()..httpClientAdapter = backend);
    await expectLater(repository.page(language: 'en', page: 0),
        throwsA(isA<ApiException>().having((e) => e.message, 'message', 'lang must be one of [fr, de]')));
  });
}
