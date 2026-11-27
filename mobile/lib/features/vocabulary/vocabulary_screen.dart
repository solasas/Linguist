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

/// Words tab: the count, today's due card, search and the list of saved words.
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
      body: switch (vocabulary) {
        // keep showing the words while reloading or after a failed refresh
        AsyncValue(:final value?) => _content(value),
        AsyncError(:final error) when !vocabulary.isLoading => SafeArea(
            child: ErrorView(
              error: error,
              fallback: 'Could not load your words.',
              onRetry: () => ref.invalidate(vocabularyProvider),
            ),
          ),
        _ => const Center(child: CircularProgressIndicator(color: Palette.ink, strokeWidth: 2)),
      },
    );
  }

  Widget _content(VocabList list) {
    final words = list.words.where((w) => w.matches(_query)).toList();
    final mastered = list.words.where((w) => w.mastered).length;
    return RefreshIndicator(
      color: Palette.ink,
      onRefresh: () => refreshKeepingContent(context, () => ref.refresh(vocabularyProvider.future),
          fallback: "Couldn't refresh your words. Please try again."),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(Space.screenX, MediaQuery.paddingOf(context).top + 24, Space.screenX, Space.underNav),
        children: [
          Semantics(
            label: '${list.words.length} saved words, $mastered mastered, ${list.dueCount} due',
            excludeSemantics: true,
            child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text('${list.words.length}', style: Typo.statNumeral.copyWith(fontSize: 112)),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(list.words.length == 1 ? 'word' : 'words',
                    style: Typo.headlineL.copyWith(fontStyle: FontStyle.italic, fontSize: 54)),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                  Text('$mastered MASTERED', style: Typo.kicker.copyWith(fontSize: 12, letterSpacing: 2)),
                  const SizedBox(height: 6),
                  Text('${list.dueCount} DUE', style: Typo.kicker.copyWith(fontSize: 12, letterSpacing: 2)),
                ]),
              ),
            ]),
          ),
          const SizedBox(height: 18),
          ReviewNowButton(dueCount: list.dueCount),
          const SizedBox(height: 18),
          TextField(
            key: const Key('vocabulary-search'),
            decoration: InputDecoration(
              hintText: 'Search a word or meaning',
              prefixIcon: const Padding(padding: EdgeInsets.only(left: 14, right: 4), child: Icon(Icons.search)),
            ),
            onChanged: (q) => setState(() => _query = q),
          ),
          const SizedBox(height: 18),
          Container(height: 1.5, color: Palette.ruleStrong),
          if (words.isEmpty) VocabularyEmptyView(searching: list.words.isNotEmpty),
          for (final word in words) WordTile(key: Key('word-${word.id}'), word: word),
        ],
      ),
    );
  }
}
