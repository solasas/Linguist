import 'package:flutter/material.dart';

import '../../vocabulary/vocab_word.dart';
import 'card_back.dart';
import 'card_front.dart';

/// Tap to flip between the word and its meaning.
class Flashcard extends StatelessWidget {
  const Flashcard({super.key, required this.word, required this.flipped, required this.onTap});

  final VocabWord word;
  final bool flipped;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      key: const Key('flashcard'),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            transitionBuilder: (child, animation) => ScaleTransition(scale: animation, child: child),
            child: SizedBox(
              key: ValueKey(flipped),
              width: double.infinity,
              child: SingleChildScrollView(child: flipped ? CardBack(word: word) : CardFront(word: word)),
            ),
          ),
        ),
      ),
    );
  }
}
