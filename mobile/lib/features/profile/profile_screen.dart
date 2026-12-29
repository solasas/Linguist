import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../design/design.dart';
import '../auth/auth_repository.dart';
import '../onboarding/profile_repository.dart';
import 'profile_summary.dart';
import 'tap_sharing.dart';

/// Profile, opened from Today: the learner's settings, feedback and sign out.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider).value;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(Space.screen, 12, Space.screen, 24),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Row(children: [
              if (context.canPop())
                SquareIconButton(icon: Icons.arrow_back, align: Alignment.centerLeft, tooltip: 'Back', onPressed: () => context.pop()),
            ]),
            const SizedBox(height: 14),
            Text(profile?.displayName == null ? 'Profile' : profile!.displayName!, style: Typo.greeting),
            const SizedBox(height: 22),
            if (profile != null) ProfileSummary(profile: profile),
            const SizedBox(height: 26),
            if (profile != null) TapSharing(on: profile.shareTaps),
            _Row(key: const Key('send-feedback'), label: 'Send feedback', onTap: () => context.push('/feedback?from=profile')),
            _Row(key: const Key('sign-out'), label: 'Sign out', onTap: () => ref.read(authRepositoryProvider).signOut()),
          ]),
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({super.key, required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 56),
          decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Signal.rule))),
          child: Row(children: [
            Expanded(child: Text(label, style: Typo.body(16, weight: 500))),
            const Icon(Icons.chevron_right, size: 22, color: Signal.textMuted),
          ]),
        ),
      );
}
