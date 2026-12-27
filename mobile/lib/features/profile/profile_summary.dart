import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/labels.dart';
import '../../design/design.dart';
import '../onboarding/profile.dart';

/// The learner's settings between hairlines.
class ProfileSummary extends StatelessWidget {
  const ProfileSummary({super.key, required this.profile});

  final Profile profile;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const Hairline(),
      InkWell(
        key: const Key('change-language'),
        onTap: () => context.push('/profile/language'),
        child: _row('Reading', 'Learning ${languageName(profile.targetLanguage)} at ${selfReportedLevel(profile.cefrLevel)}',
            action: 'Change'),
      ),
      _row('Words explained in', 'Explanations in ${languageName(profile.explanationLanguage)}'),
      _row('Topics', profile.interests.map(capitalize).join(', ')),
      _row('Daily goal', 'Daily goal: ${profile.dailyGoalMinutes} min'),
    ]);
  }

  Widget _row(String label, String value, {String? action}) => Container(
        padding: const EdgeInsets.symmetric(vertical: Space.rowY),
        decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Signal.rule))),
        child: Row(children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Label(label),
              const SizedBox(height: 4),
              Text(value, style: Typo.bodyText),
            ]),
          ),
          if (action != null) ...[
            const SizedBox(width: 12),
            Text(action, style: Typo.body(14, weight: 700, color: Signal.signal)),
          ],
        ]),
      );
}
