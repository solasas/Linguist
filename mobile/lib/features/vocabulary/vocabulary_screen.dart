import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/widgets/error_view.dart';
import '../../core/widgets/snack.dart';
import '../../design/design.dart';
import 'vocab_word.dart';
import 'vocabulary_repository.dart';
import 'widgets/review_now_button.dart';
import 'widgets/vocabulary_empty_view.dart';
import 'widgets/word_tile.dart';

/// Words tab: how many words, "Practise N words", search and the saved words.
class VocabularyScreen extends ConsumerStatefulWidget {
  const VocabularyScreen({super.key});

  @override
  ConsumerState<VocabularyScreen> createState() => _VocabularyScreenState();
}

class _VocabularyScreenState extends ConsumerState<VocabularyScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final vocabulary = ref.watch(vocabularyProvider);
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: switch (vocabulary) {
          AsyncValue(:final value?) => _content(value),
          AsyncError(:final error) when !vocabulary.isLoading => ErrorView(
              error: error, fallback: 'Could not load your words.', onRetry: () => ref.invalidate(vocabularyProvider)),
          _ => const Center(child: CircularProgressIndicator(strokeWidth: 2)),
        },
      ),
    );
  }

  Widget _content(VocabList list) {
    final words = list.words.where((w) => w.matches(_query)).toList();
    final known = list.words.where((w) => w.mastered).length;
    return RefreshIndicator(
      onRefresh: () => refreshKeepingContent(context, () => ref.refresh(vocabularyProvider.future),
          fallback: "Couldn't refresh your words. Please try again."),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(Space.screen, 20, Space.screen, 24),
        children: [
          const Label('Your words'),
          const SizedBox(height: 10),
          Text.rich(
            TextSpan(children: [
              TextSpan(text: '${list.words.length}', style: Typo.display(64, weight: 800, width: 70, color: Signal.signal)),
              TextSpan(text: list.words.length == 1 ? ' word saved' : ' words saved', style: Typo.sectionTitle),
            ]),
          ),
          const SizedBox(height: 4),
          Text('$known you know well · ${list.dueCount} to practise', style: Typo.body(14, color: Signal.textMuted)),
          const SizedBox(height: 20),
          ReviewNowButton(dueCount: list.dueCount),
          const SizedBox(height: 18),
          TextField(
            key: const Key('vocabulary-search'),
            decoration: const InputDecoration(hintText: 'Search a word or meaning', prefixIcon: Icon(Icons.search)),
            onChanged: (q) => setState(() => _query = q),
          ),
          const SizedBox(height: 8),
          if (words.isEmpty) VocabularyEmptyView(searching: list.words.isNotEmpty),
          for (final word in words) WordTile(key: Key('word-${word.id}'), word: word),
        ],
      ),
    );
  }
}
