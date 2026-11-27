import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../design/design.dart';
import '../../vocabulary/vocab_word.dart';
import 'card_back.dart';
import 'card_front.dart';

/// A paper card on a fanned stack; tap to reveal the meaning under the word.
class Flashcard extends StatelessWidget {
  const Flashcard({super.key, required this.word, required this.flipped, required this.onTap, this.stacked = true});

  final VocabWord word;
  final bool flipped;
  final VoidCallback onTap;
  final bool stacked; // more cards behind this one

  @override
  Widget build(BuildContext context) {
    return Stack(clipBehavior: Clip.none, children: [
      if (stacked) ...[
        Positioned.fill(
          child: Transform.rotate(
            angle: 3 * math.pi / 180,
            child: _back(Palette.inkRaised),
          ),
        ),
        Positioned.fill(
          child: Transform.rotate(
            angle: -2 * math.pi / 180,
            child: _back(Palette.highlightB),
          ),
        ),
      ],
      Material(
        key: const Key('flashcard'),
        color: Palette.paper,
        borderRadius: BorderRadius.circular(Radii.flashcard + 6),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox.expand(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(26, 28, 26, 26),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                CardFront(word: word),
                AnimatedSize(
                  duration: const Duration(milliseconds: 200),
                  alignment: Alignment.topCenter,
                  child: flipped
                      ? CardBack(word: word)
                      : Padding(
                          padding: const EdgeInsets.only(top: 28),
                          child: Text('TAP TO SHOW THE MEANING', style: Typo.micro),
                        ),
                ),
              ]),
            ),
          ),
        ),
      ),
    ]);
  }

  Widget _back(Color color) => DecoratedBox(
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(Radii.flashcard + 6)),
      );
}
