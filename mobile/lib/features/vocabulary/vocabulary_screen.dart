import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/widgets/error_view.dart';
import '../../core/widgets/snack.dart';
import 'vocab_word.dart';
import 'vocabulary_repository.dart';
import 'widgets/review_now_button.dart';
import 'widgets/vocabulary_empty_view.dart';
import 'widgets/word_tile.dart';

/// Vocabulary tab: "Review now (N due)" and a searchable list of saved words.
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
      appBar: AppBar(title: const Text('Vocabulary')),
      body: switch (vocabulary) {
        // keep showing the words while reloading or after a failed refresh
        AsyncValue(:final value?) => _content(value),
        AsyncError(:final error) when !vocabulary.isLoading => ErrorView(
            error: error,
            fallback: 'Could not load your words.',
            onRetry: () => ref.invalidate(vocabularyProvider),
          ),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }

  Widget _content(VocabList list) {
    final words = list.words.where((w) => w.matches(_query)).toList();
    return RefreshIndicator(
      onRefresh: () => refreshKeepingContent(context, () => ref.refresh(vocabularyProvider.future),
          fallback: "Couldn't refresh your words. Please try again."),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: ReviewNowButton(dueCount: list.dueCount),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SearchBar(
              key: const Key('vocabulary-search'),
              hintText: 'Search ${list.words.length} saved words',
              leading: const Icon(Icons.search),
              onChanged: (q) => setState(() => _query = q),
            ),
          ),
          if (words.isEmpty) VocabularyEmptyView(searching: list.words.isNotEmpty),
          for (final word in words) WordTile(key: Key('word-${word.id}'), word: word),
        ],
      ),
    );
  }
}
