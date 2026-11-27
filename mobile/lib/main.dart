import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app/router.dart';
import 'design/theme.dart';
import 'core/config.dart';
import 'features/auth/auth_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  installErrorHandlers();
  if (!AppConfig.isConfigured) {
    runApp(const _MissingConfigApp());
    return;
  }
  await Supabase.initialize(url: AppConfig.supabaseUrl, publishableKey: AppConfig.supabasePublishableKey);
  runApp(ProviderScope(
    overrides: [
      authRepositoryProvider.overrideWithValue(SupabaseAuthRepository(Supabase.instance.client.auth)),
    ],
    child: const LinguistApp(),
  ));
}

class LinguistApp extends ConsumerWidget {
  const LinguistApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'Linguist',
      theme: dailyEditionTheme(), // "Daily Edition": one paper theme with ink surfaces
      routerConfig: ref.watch(routerProvider),
      // dark status bar on paper by default; ink screens set a light one
      builder: (context, child) =>
          AnnotatedRegion<SystemUiOverlayStyle>(value: SystemUiOverlayStyle.dark, child: child ?? const SizedBox()),
    );
  }
}

/// Last line of defence: unexpected errors are logged (never shown raw), and a widget that fails to build shows a
/// friendly message in release builds instead of a red or grey error screen.
void installErrorHandlers() {
  final previous = FlutterError.onError;
  FlutterError.onError = (details) {
    debugPrint('Unhandled Flutter error: ${details.exceptionAsString()}');
    previous?.call(details);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    debugPrint('Unhandled error: $error');
    return true; // handled: don't crash the app
  };
  if (kReleaseMode) {
    ErrorWidget.builder = (_) => const Material(
          child: Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text('Something went wrong on this screen. Please go back and try again.',
                  textAlign: TextAlign.center),
            ),
          ),
        );
  }
}

class _MissingConfigApp extends StatelessWidget {
  const _MissingConfigApp();

  @override
  Widget build(BuildContext context) => const MaterialApp(
        home: Scaffold(
          body: Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text('Missing SUPABASE_URL / SUPABASE_PUBLISHABLE_KEY.\n'
                  'Run with --dart-define-from-file=env.json (see env.example.json).'),
            ),
          ),
        ),
      );
}
