import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/core/api_client.dart';
import 'package:linguist/core/errors.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show AuthException, AuthRetryableFetchException;

DioException withResponse(int status, Object? data) {
  final options = RequestOptions(path: '/api/profile');
  return DioException(
    requestOptions: options,
    response: Response(requestOptions: options, statusCode: status, data: data),
  );
}

DioException ofType(DioExceptionType type) =>
    DioException(requestOptions: RequestOptions(path: '/x'), type: type, error: 'SocketException: Failed host lookup');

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

  test('the friendly 503 from the backend is shown as is', () {
    final e = ApiException.fromDio(withResponse(503, {
      'title': 'AI service unavailable',
      'status': 503,
      'detail': 'The AI tutor is not available right now. Please try again in a minute.',
      'requestId': 'abc',
    }));
    expect(e.message, 'The AI tutor is not available right now. Please try again in a minute.');
  });

  test('404 is recognised as not found', () {
    expect(ApiException.fromDio(withResponse(404, {'title': 'Resource not found', 'status': 404})).isNotFound,
        isTrue);
  });

  test('no connection is "offline"; timeouts say so; raw error text is never used', () {
    for (final type in [DioExceptionType.connectionError, DioExceptionType.unknown]) {
      final e = ApiException.fromDio(ofType(type));
      expect(e.isOffline, isTrue, reason: '$type');
      expect(e.message, ApiException.offlineMessage);
    }
    for (final type in [DioExceptionType.connectionTimeout, DioExceptionType.receiveTimeout]) {
      final e = ApiException.fromDio(ofType(type));
      expect(e.isOffline, isFalse);
      expect(e.message, ApiException.timeoutMessage);
    }
  });

  test('responses without a ProblemDetail body get a message for their status', () {
    expect(ApiException.fromDio(withResponse(502, '<html>Bad gateway</html>')).message, ApiException.serverMessage);
    expect(ApiException.fromDio(withResponse(401, null)).message, contains('session has expired'));
    expect(ApiException.fromDio(withResponse(418, {'unexpected': true})).message, 'The request failed. Please try again.');
  });

  test('friendlyMessage never shows raw exceptions', () {
    expect(friendlyMessage(StateError('Bad state: no element'), fallback: 'Oops'), 'Oops');
    expect(friendlyMessage(const FormatException('Unexpected character')), 'Something went wrong. Please try again.');
    expect(friendlyMessage(AuthRetryableFetchException(message: 'ClientException: Connection refused')),
        ApiException.offlineMessage);
    expect(friendlyMessage(const AuthException('ClientException with SocketException: Connection failed')),
        ApiException.offlineMessage);
    expect(friendlyMessage(const AuthException('Invalid login credentials')), 'Invalid login credentials');
    expect(isOfflineError(AuthRetryableFetchException(message: 'x')), isTrue);
  });
}
