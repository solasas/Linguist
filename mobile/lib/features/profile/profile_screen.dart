import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/dates.dart';
import '../../design/design.dart';
import '../auth/auth_repository.dart';
import '../onboarding/profile_repository.dart';
import 'profile_summary.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider).value;
    final name = profile?.displayName;
    final since = profile?.memberSince;
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(Space.screenX, MediaQuery.paddingOf(context).top + 24, Space.screenX, Space.underNav),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Kicker(since == null ? 'Profile' : 'Reader since ${shortDate(since)} ${since.year}', color: Palette.inkMuted),
          const SizedBox(height: 12),
          Text.rich(
            name == null
                ? const TextSpan(children: [
                    TextSpan(text: 'Your '),
                    TextSpan(text: 'profile.', style: TextStyle(fontStyle: FontStyle.italic)),
                  ])
                : TextSpan(text: '$name.'),
            style: Typo.screenTitle,
          ),
          const SizedBox(height: 16),
          Container(height: 3, color: Palette.ruleStrong),
          const SizedBox(height: 24),
          if (profile != null) ProfileSummary(profile: profile),
          const SizedBox(height: 28),
          const SectionLabel('The desk', ruleWidth: 1.5),
          _ActionRow(
            key: const Key('send-feedback'),
            icon: Icons.edit_note,
            label: 'Send feedback',
            onTap: () => context.push('/feedback?from=profile'),
          ),
          _ActionRow(
            key: const Key('sign-out'),
            icon: Icons.logout,
            label: 'Sign out',
            onTap: () => ref.read(authRepositoryProvider).signOut(),
          ),
        ]),
      ),
    );
  }
}

class _ActionRow extends StatelessWidget {
  const _ActionRow({super.key, required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Palette.rule))),
        child: Row(children: [
          Icon(icon, color: Palette.ink),
          const SizedBox(width: 14),
          Expanded(child: Text(label, style: Typo.button.copyWith(color: Palette.ink, fontSize: 17))),
          const Icon(Icons.arrow_forward, size: 18, color: Palette.ink),
        ]),
      ),
    );
  }
}
