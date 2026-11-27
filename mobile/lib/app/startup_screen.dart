import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/widgets/error_view.dart';
import '../features/onboarding/profile_repository.dart';

/// Shown while the profile loads after sign-in (the router then moves on), or when loading it failed.
class StartupScreen extends ConsumerWidget {
  const StartupScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider);
    return Scaffold(
      body: profile.hasError && !profile.isLoading
          ? ErrorView(error: profile.error, onRetry: () => ref.invalidate(profileProvider))
          : const Center(child: CircularProgressIndicator()),
    );
  }
}
