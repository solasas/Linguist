import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/auth/auth_repository.dart';
import 'auth_interceptor.dart';
import 'config.dart';

/// Error from the backend, parsed from its RFC 9457 ProblemDetail body.
class ApiException implements Exception {
  ApiException({required this.status, required this.title, this.detail});

  final int status;
  final String title;
  final String? detail;

  bool get isNotFound => status == 404;

  String get message => detail ?? title;

  factory ApiException.fromDio(DioException e) {
    final response = e.response;
    final data = response?.data;
    if (data is Map && data['title'] != null) {
      return ApiException(
        status: (data['status'] as num?)?.toInt() ?? response?.statusCode ?? 0,
        title: data['title'] as String,
        detail: data['detail'] as String?,
      );
    }
    return ApiException(
      status: response?.statusCode ?? 0,
      title: response == null ? 'Network error' : 'Request failed',
      detail: response == null ? 'Could not reach the server. Check your connection.' : null,
    );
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
