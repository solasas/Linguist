import 'package:flutter/material.dart';

class VocabularyEmptyView extends StatelessWidget {
  const VocabularyEmptyView({super.key, required this.searching});

  final bool searching;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          Icon(searching ? Icons.search_off : Icons.bookmark_border,
              size: 48, color: Theme.of(context).colorScheme.outline),
          const SizedBox(height: 12),
          Text(
            searching ? 'No saved word matches.' : 'No saved words yet.\nTap a word while reading and choose "Save word".',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
