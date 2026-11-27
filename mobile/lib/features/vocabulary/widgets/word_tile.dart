import 'package:flutter/material.dart';

import '../vocab_word.dart';

class WordTile extends StatelessWidget {
  const WordTile({super.key, required this.word});

  final VocabWord word;

  @override
  Widget build(BuildContext context) {
    final meaning = word.shortMeaning;
    return ListTile(
      title: Text(word.headword),
      subtitle: Text(
        [if (word.surfaceForm != word.headword) word.surfaceForm, ?meaning].join(' · '),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: word.due ? Chip(label: const Text('Due'), visualDensity: VisualDensity.compact) : null,
    );
  }
}
