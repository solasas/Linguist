import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../api/export.dart';
import 'reader_article.dart';
import 'reader_repository.dart';

typedef SentenceKey = ({int articleId, int sentenceId});
typedef WordKey = ({int articleId, int sentenceId, String surfaceForm, String? easierKey});
typedef EasierKey = ({int articleId, int batch});

// These providers are not auto-disposed: every explanation stays in memory for the session, so tapping the
// same word or sentence again shows the answer instantly. Riverpod's automatic retry is off: a failure is
// shown with a Retry button, which calls ref.invalidate.

Duration? _noRetry(int retryCount, Object error) => null;

final articleProvider = FutureProvider.family<ReaderArticle, int>(
    (ref, id) => ref.watch(readerRepositoryProvider).article(id),
    retry: _noRetry);

/// Other sources' versions of this story. Asked again on every visit: opening one changes which is next.
final versionsProvider = FutureProvider.autoDispose.family<List<StoryVersion>, int>(
    (ref, id) => ref.watch(readerRepositoryProvider).versions(id),
    retry: _noRetry);

final wordMeaningProvider = FutureProvider.family<WordMeaning, WordKey>((ref, key) =>
    ref.watch(readerRepositoryProvider).word(key.articleId, key.sentenceId, key.surfaceForm, easierKey: key.easierKey),
    retry: _noRetry);

/// Easier versions for one batch of an article's too-hard sentences, in reading order. Each batch is asked for when
/// one of its sentences (or the batch before it) comes near the screen, so unread text costs nothing.
final easierProvider = FutureProvider.family<Map<int, EasierSentence>, EasierKey>((ref, key) async {
  final article = await ref.watch(articleProvider(key.articleId).future);
  final ids = [for (final s in article.sentences) if (s.tooHard) s.id]
      .skip(key.batch * easierBatch).take(easierBatch).toList();
  return ids.isEmpty ? const {} : ref.watch(readerRepositoryProvider).easier(key.articleId, ids);
}, retry: _noRetry);

/// Words the learner said they know in this session (lower case), so their underline goes at once.
class KnownNow extends Notifier<Set<String>> {
  @override
  Set<String> build() => const {};

  void add(String surfaceForm) => state = {...state, surfaceForm.toLowerCase()};
}

final knownNowProvider = NotifierProvider<KnownNow, Set<String>>(KnownNow.new);

final sentenceExplanationProvider = FutureProvider.family<SentenceExplanation, SentenceKey>(
    (ref, key) => ref.watch(readerRepositoryProvider).explainSentence(key.articleId, key.sentenceId),
    retry: _noRetry);

final summaryProvider = FutureProvider.family<ArticleSummary, int>(
    (ref, articleId) => ref.watch(readerRepositoryProvider).summary(articleId),
    retry: _noRetry);

/// Words saved in this session (lower-case surface forms per article), so the sheet shows "Saved".
class SavedWords extends Notifier<Set<String>> {
  @override
  Set<String> build() => const {};

  static String key(int articleId, String surfaceForm) => '$articleId:${surfaceForm.toLowerCase()}';

  void add(int articleId, String surfaceForm) => state = {...state, key(articleId, surfaceForm)};
}

final savedWordsProvider = NotifierProvider<SavedWords, Set<String>>(SavedWords.new);
