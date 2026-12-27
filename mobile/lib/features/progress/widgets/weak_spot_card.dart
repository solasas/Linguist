import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/labels.dart';
import '../../../design/design.dart';
import '../progress_data.dart';

/// Plain titles for the kinds of mistakes, without grammar terms (see the design's copy rules).
String weakSpotTitle(String category, String language) => switch (category) {
      'GENDER' => switch (language) { 'fr' => 'le or la?', 'hi' => 'का, के or की?', _ => 'der, die or das?' },
      'CONJUGATION' => 'Verb endings',
      'WORD_ORDER' => 'Word order',
      'PREPOSITION' => 'Little linking words',
      'SPELLING' => 'Spelling',
      'VOCABULARY' => 'Choosing the right word',
      _ => mistakeCategoryLabel(category),
    };

/// "YOU OFTEN MIX THESE UP": the most frequent mistake, as a paper card that opens a short practice chat.
class WeakSpotCard extends StatelessWidget {
  const WeakSpotCard({super.key, required this.area, required this.language});

  final WeakAreaStat area;
  final String language;

  @override
  Widget build(BuildContext context) {
    void open() => context.push('/chat?focus=${area.category}');
    return Semantics(
      button: true,
      label: 'You often mix these up: ${weakSpotTitle(area.category, language)}. Practise with your tutor',
      excludeSemantics: true,
      child: Material(
        color: Signal.paper,
        child: InkWell(
          key: Key('weak-${area.category}'),
          onTap: open,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
            child: Row(children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Label('You often mix these up', color: Signal.textOnPaperMuted),
                  const SizedBox(height: 6),
                  Text(weakSpotTitle(area.category, language), style: Typo.sectionTitle.copyWith(color: Signal.textOnPaper)),
                  const SizedBox(height: 4),
                  Text('${area.count} times lately · 2-minute practice with your tutor',
                      style: Typo.body(14, color: Signal.textOnPaperSoft)),
                ]),
              ),
              const SizedBox(width: 12),
              Container(
                width: 54,
                height: 54,
                color: Signal.ink,
                child: const Icon(Icons.arrow_forward, color: Signal.signal),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
