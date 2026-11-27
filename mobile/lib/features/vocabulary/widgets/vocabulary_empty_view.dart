import 'package:flutter/material.dart';

import '../../../design/design.dart';

class VocabularyEmptyView extends StatelessWidget {
  const VocabularyEmptyView({super.key, required this.searching});

  final bool searching;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 36),
      child: Column(
        children: [
          Text(searching ? 'No match.' : 'No words yet.', style: Typo.headlineM.copyWith(fontStyle: FontStyle.italic)),
          const SizedBox(height: 8),
          Text(
            searching ? 'No saved word matches.' : 'No saved words yet.\nTap a word while reading and choose "Save to my words".',
            textAlign: TextAlign.center,
            style: Typo.body,
          ),
        ],
      ),
    );
  }
}
