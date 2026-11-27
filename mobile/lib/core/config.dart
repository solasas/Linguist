/// App settings. Values come from the config file env.json (copy env.example.json), passed at build time with
/// `flutter run --dart-define-from-file=env.json`.
class AppConfig {
  static const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const supabasePublishableKey = String.fromEnvironment('SUPABASE_PUBLISHABLE_KEY');

  /// Spring backend; every endpoint is under /api. Android emulators reach the host machine at 10.0.2.2.
  static const apiBaseUrl =
      String.fromEnvironment('API_BASE_URL', defaultValue: 'http://localhost:8080');

  /// Where Supabase sends the browser back after Google sign-in (deep link registered in
  /// AndroidManifest.xml and Info.plist; also add it to Supabase → Authentication → URL Configuration).
  static const authRedirectUrl =
      String.fromEnvironment('AUTH_REDIRECT_URL', defaultValue: 'io.linguist.app://login-callback');

  /// Sent with feedback; set by the build (see README "Release"), defaults to pubspec's version.
  static const appVersion = String.fromEnvironment('APP_VERSION', defaultValue: '1.0.0+1');

  static bool get isConfigured => supabaseUrl.isNotEmpty && supabasePublishableKey.isNotEmpty;
}
