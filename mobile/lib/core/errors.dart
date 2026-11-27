import 'package:supabase_flutter/supabase_flutter.dart' show AuthException, AuthRetryableFetchException;

import 'api_client.dart';

/// A message that is safe to show for any error: the backend's ProblemDetail text, a network description, a
/// readable Supabase auth message, or [fallback]. Raw exception text (stack traces, class names) never reaches
/// the learner.
String friendlyMessage(Object? error, {String fallback = 'Something went wrong. Please try again.'}) {
  if (error is ApiException) return error.message;
  if (error is AuthRetryableFetchException) return ApiException.offlineMessage;
  if (error is AuthException) {
    final message = error.message;
    // Supabase wraps network failures in AuthException with the client's text; don't show those.
    if (message.contains('Exception') || message.contains('SocketException') || message.isEmpty) {
      return ApiException.offlineMessage;
    }
    return message;
  }
  return fallback;
}

/// Whether the error means the device could not reach the server.
bool isOfflineError(Object? error) =>
    (error is ApiException && error.isOffline) || error is AuthRetryableFetchException;
