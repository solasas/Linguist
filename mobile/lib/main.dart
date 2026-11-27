import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app/router.dart';
import 'core/config.dart';
import 'features/auth/auth_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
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

/// The one seed colour the Material 3 light and dark schemes are generated from.
const seedColor = Colors.indigo;

class LinguistApp extends ConsumerWidget {
  const LinguistApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'Linguist',
      theme: ThemeData(colorSchemeSeed: seedColor, useMaterial3: true),
      darkTheme: ThemeData(colorSchemeSeed: seedColor, brightness: Brightness.dark, useMaterial3: true),
      routerConfig: ref.watch(routerProvider),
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
