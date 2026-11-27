import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/auth/auth_repository.dart';
import 'auth_interceptor.dart';
import 'config.dart';

/// Error from the backend, parsed from its RFC 9457 ProblemDetail body, or a friendly description of a network
/// failure. [message] is always safe to show to the learner.
class ApiException implements Exception {
  ApiException({required this.status, required this.title, this.detail, this.isOffline = false});

  final int status; // 0 when no response arrived
  final String title;
  final String? detail;

  /// No connection to the server (offline, DNS, refused). Timeouts are not offline.
  final bool isOffline;

  bool get isNotFound => status == 404;

  String get message => detail ?? title;

  static const offlineMessage = "You're offline or the server can't be reached. Check your connection and try again.";
  static const timeoutMessage = 'The server took too long to answer. Please try again.';
  static const serverMessage = 'Something went wrong on our side. Please try again in a moment.';

  factory ApiException.fromDio(DioException e) {
    final response = e.response;
    final data = response?.data;
    if (data is Map && data['title'] is String) {
      final detail = data['detail'];
      return ApiException(
        status: (data['status'] as num?)?.toInt() ?? response?.statusCode ?? 0,
        title: data['title'] as String,
        detail: detail is String ? detail : null,
      );
    }
    switch (e.type) {
      case DioExceptionType.connectionError:
        return ApiException(status: 0, title: 'Offline', detail: offlineMessage, isOffline: true);
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiException(status: 0, title: 'Timeout', detail: timeoutMessage);
      default:
        break;
    }
    final status = response?.statusCode ?? 0;
    if (response == null) {
      return ApiException(status: 0, title: 'Offline', detail: offlineMessage, isOffline: true);
    }
    // No ProblemDetail body (e.g. a proxy's HTML page): never show it, describe the status instead.
    final detail = switch (status) {
      401 => 'Your session has expired. Please sign in again.',
      403 => "You don't have access to this.",
      404 => "This couldn't be found. It may have been removed.",
      >= 500 => serverMessage,
      _ => 'The request failed. Please try again.',
    };
    return ApiException(status: status, title: 'Request failed', detail: detail);
  }

  @override
  String toString() => 'ApiException($status, $title, $detail)';
}

/// Dio client for the backend; [AuthInterceptor] sends the Supabase access token with every request.
final dioProvider = Provider<Dio>((ref) {
  final auth = ref.watch(authRepositoryProvider);
  return Dio(BaseOptions(
    baseUrl: AppConfig.apiBaseUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 30),
  ))
    ..interceptors.add(AuthInterceptor(() => auth.accessToken));
});

/// Runs a request and turns dio errors into [ApiException].
Future<T> apiCall<T>(Future<T> Function() request) async {
  try {
    return await request();
  } on DioException catch (e) {
    throw ApiException.fromDio(e);
  }
}
