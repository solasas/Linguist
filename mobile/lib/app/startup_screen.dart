import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/widgets/error_view.dart';
import '../design/design.dart';
import '../features/auth/auth_repository.dart';
import '../features/onboarding/profile_repository.dart';

/// Shown while the profile loads after sign-in (the router then moves on), or when loading it failed.
/// On failure the learner can retry or sign out (e.g. when the session has expired).
class StartupScreen extends ConsumerWidget {
  const StartupScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider);
    return Scaffold(
      body: profile.hasError && !profile.isLoading
          ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ErrorView(
                  error: profile.error,
                  fallback: "Your profile couldn't be loaded.",
                  onRetry: () => ref.invalidate(profileProvider),
                ),
                TextButton(
                  key: const Key('startup-sign-out'),
                  onPressed: () => ref.read(authRepositoryProvider).signOut(),
                  child: const Text('Sign out'),
                ),
              ],
            )
          : const Center(child: CircularProgressIndicator(color: Palette.ink, strokeWidth: 2)),
    );
  }
}
