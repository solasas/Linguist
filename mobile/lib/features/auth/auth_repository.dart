import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/config.dart';

/// Thin wrapper over Supabase Auth so screens and tests don't depend on Supabase directly.
abstract class AuthRepository {
  bool get isSignedIn;
  String? get accessToken;
  Stream<bool> get signedInChanges;
  Future<void> signIn(String email, String password);

  /// Returns true when the account is ready; false when Supabase sent a confirmation email first.
  Future<bool> signUp(String email, String password);

  /// Opens Google sign-in in the browser; the session arrives later through [signedInChanges].
  Future<void> signInWithGoogle();
  Future<void> signOut();
}

class SupabaseAuthRepository implements AuthRepository {
  SupabaseAuthRepository(this._auth);

  final GoTrueClient _auth;

  @override
  bool get isSignedIn => _auth.currentSession != null;

  @override
  String? get accessToken => _auth.currentSession?.accessToken;

  @override
  Stream<bool> get signedInChanges => _auth.onAuthStateChange.map((s) => s.session != null);

  @override
  Future<void> signIn(String email, String password) =>
      _auth.signInWithPassword(email: email, password: password);

  @override
  Future<bool> signUp(String email, String password) async {
    final response = await _auth.signUp(email: email, password: password);
    return response.session != null;
  }

  @override
  Future<void> signInWithGoogle() async {
    await _auth.signInWithOAuth(OAuthProvider.google, redirectTo: kIsWeb ? null : AppConfig.authRedirectUrl);
  }

  @override
  Future<void> signOut() => _auth.signOut();
}

/// Overridden in main.dart once Supabase is initialized, and in tests with a fake.
final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => throw UnimplementedError('authRepositoryProvider must be overridden'),
);
