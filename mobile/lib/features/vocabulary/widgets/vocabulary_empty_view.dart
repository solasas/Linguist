import 'package:flutter/material.dart';

import '../../../design/design.dart';

class VocabularyEmptyView extends StatelessWidget {
  const VocabularyEmptyView({super.key, required this.searching});

  final bool searching;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Text(
        searching ? 'No saved word matches.' : 'No saved words yet.\nTap a yellow-lined word while reading and choose "Save to my words".',
        style: Typo.body(15, color: Signal.textMuted),
      ),
    );
  }
}
