import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/dates.dart';
import '../../../core/labels.dart';
import '../../../design/design.dart';
import '../../onboarding/profile_repository.dart';
import '../../progress/progress_repository.dart';

/// Dateline with the edition number and streak, "Your edition, {name}." and the meta line.
class EditionHeader extends ConsumerWidget {
  const EditionHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider).value;
    final streak = ref.watch(progressProvider).value?.streakDays;
    final now = DateTime.now();
    final name = profile?.displayName;
    final language = profile?.targetLanguage;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        Expanded(
          child: Text('${dateline(now)} · Nº ${editionNumber(profile?.memberSince, now)}',
              style: Typo.kicker.copyWith(fontSize: 12, letterSpacing: 2)),
        ),
        if (streak != null && streak > 0) _StreakPill(days: streak),
      ]),
      const SizedBox(height: 22),
      Text.rich(
        TextSpan(children: [
          const TextSpan(text: 'Your '),
          TextSpan(text: name == null ? 'edition.' : 'edition,', style: const TextStyle(fontStyle: FontStyle.italic)),
          if (name != null) TextSpan(text: '\n$name.'),
        ]),
        key: const Key('edition-title'),
        style: Typo.screenTitle,
      ),
      const SizedBox(height: 18),
      if (language != null)
        Text(
          [languageName(language), if (profile?.cefrLevel != null) '${profile!.cefrLevel} self-reported', 'picked for you']
              .join(' · ')
              .toUpperCase(),
          style: Typo.kicker.copyWith(color: Palette.inkMuted, fontWeight: FontWeight.w500, letterSpacing: 1.6),
        ),
      const SizedBox(height: 16),
      Container(height: 3, color: Palette.ruleStrong),
    ]);
  }
}

class _StreakPill extends StatelessWidget {
  const _StreakPill({required this.days});

  final int days;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '$days-day streak',
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(color: Palette.ink, borderRadius: BorderRadius.circular(Radii.chip)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.local_fire_department, size: 16, color: Palette.flame),
          const SizedBox(width: 8),
          Text('$days ${days == 1 ? 'DAY' : 'DAYS'}', style: Typo.kicker.copyWith(color: Palette.onInk, fontSize: 12, letterSpacing: 2)),
        ]),
      ),
    );
  }
}
