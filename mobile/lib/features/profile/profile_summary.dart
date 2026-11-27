import 'package:flutter/material.dart';

import '../../core/labels.dart';
import '../../design/design.dart';
import '../onboarding/profile.dart';

/// The learner's settings as a small table under "Your edition".
class ProfileSummary extends StatelessWidget {
  const ProfileSummary({super.key, required this.profile});

  final Profile profile;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionLabel('Your edition', ruleWidth: 1.5),
        _Row('Learning', 'Learning ${languageName(profile.targetLanguage)} at ${selfReportedLevel(profile.cefrLevel)}'),
        _Row('Explained in', 'Explanations in ${languageName(profile.explanationLanguage)}'),
        _Row('Topics', profile.interests.map(capitalize).join(', ')),
        _Row('Daily goal', 'Daily goal: ${profile.dailyGoalMinutes} min'),
      ],
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Palette.rule))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label.toUpperCase(), style: Typo.micro),
        const SizedBox(height: 4),
        Text(value, style: Typo.tutorBody.copyWith(fontSize: 19)),
      ]),
    );
  }
}
