import 'package:dio/dio.dart';

/// Adds `Authorization: Bearer <Supabase access token>` to every request while signed in.
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._accessToken);

  final String? Function() _accessToken;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _accessToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }
}
