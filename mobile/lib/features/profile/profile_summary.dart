import 'package:flutter/material.dart';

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
      _row('Reading', 'Learning ${languageName(profile.targetLanguage)} at ${selfReportedLevel(profile.cefrLevel)}'),
      _row('Words explained in', 'Explanations in ${languageName(profile.explanationLanguage)}'),
      _row('Topics', profile.interests.map(capitalize).join(', ')),
      _row('Daily goal', 'Daily goal: ${profile.dailyGoalMinutes} min'),
    ]);
  }

  Widget _row(String label, String value) => Container(
        padding: const EdgeInsets.symmetric(vertical: Space.rowY),
        decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Signal.rule))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Label(label),
          const SizedBox(height: 4),
          Text(value, style: Typo.bodyText),
        ]),
      );
}
