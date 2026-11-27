import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/core/api_client.dart';

DioException withResponse(int status, Object? data) {
  final options = RequestOptions(path: '/api/profile');
  return DioException(
    requestOptions: options,
    response: Response(requestOptions: options, statusCode: status, data: data),
  );
}

void main() {
  test('parses ProblemDetail bodies', () {
    final e = ApiException.fromDio(withResponse(400, {
      'title': 'Invalid request',
      'status': 400,
      'detail': "targetLanguage 'de' is not supported",
    }));
    expect(e.status, 400);
    expect(e.title, 'Invalid request');
    expect(e.message, contains('not supported'));
  });

  test('404 is recognised as not found', () {
    expect(ApiException.fromDio(withResponse(404, {'title': 'Resource not found', 'status': 404})).isNotFound,
        isTrue);
  });

  test('network failures get a readable message', () {
    final e = ApiException.fromDio(DioException(requestOptions: RequestOptions(path: '/x')));
    expect(e.status, 0);
    expect(e.message, contains('Could not reach the server'));
  });
}
