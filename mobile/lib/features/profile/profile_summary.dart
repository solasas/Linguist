import 'package:flutter/material.dart';

import '../../core/labels.dart';
import '../onboarding/profile.dart';

class ProfileSummary extends StatelessWidget {
  const ProfileSummary({super.key, required this.profile});

  final Profile profile;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ListTile(
          leading: const Icon(Icons.translate),
          title: Text('Learning ${languageName(profile.targetLanguage)} at ${selfReportedLevel(profile.cefrLevel)}'),
        ),
        ListTile(
          leading: const Icon(Icons.chat_bubble_outline),
          title: Text('Explanations in ${languageName(profile.explanationLanguage)}'),
        ),
        ListTile(
          leading: const Icon(Icons.interests_outlined),
          title: Text(profile.interests.map(capitalize).join(', ')),
        ),
        ListTile(
          leading: const Icon(Icons.timer_outlined),
          title: Text('Daily goal: ${profile.dailyGoalMinutes} min'),
        ),
      ],
    );
  }
}
