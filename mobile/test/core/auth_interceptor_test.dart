import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/core/auth_interceptor.dart';

class _Echo implements HttpClientAdapter {
  final headers = <Map<String, dynamic>>[];

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    headers.add(options.headers);
    return ResponseBody.fromString('{}', 200, headers: {Headers.contentTypeHeader: [Headers.jsonContentType]});
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  test('every request carries the current access token', () async {
    String? token = 'first';
    final echo = _Echo();
    final dio = Dio()
      ..httpClientAdapter = echo
      ..interceptors.add(AuthInterceptor(() => token));

    await dio.get<dynamic>('/api/me');
    token = 'refreshed';
    await dio.get<dynamic>('/api/feed');
    token = null;
    await dio.get<dynamic>('/api/health');

    expect(echo.headers[0]['Authorization'], 'Bearer first');
    expect(echo.headers[1]['Authorization'], 'Bearer refreshed');
    expect(echo.headers[2].containsKey('Authorization'), isFalse);
  });
}
