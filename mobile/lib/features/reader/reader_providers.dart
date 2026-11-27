import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../api/export.dart';
import 'reader_article.dart';
import 'reader_repository.dart';

typedef SentenceKey = ({int articleId, int sentenceId});
typedef WordKey = ({int articleId, int sentenceId, String surfaceForm});

// These providers are not auto-disposed: every explanation stays in memory for the session, so tapping the
// same word or sentence again shows the answer instantly. Riverpod's automatic retry is off: a failure is
// shown with a Retry button, which calls ref.invalidate.

Duration? _noRetry(int retryCount, Object error) => null;

final articleProvider = FutureProvider.family<ReaderArticle, int>(
    (ref, id) => ref.watch(readerRepositoryProvider).article(id),
    retry: _noRetry);

final wordMeaningProvider = FutureProvider.family<WordMeaning, WordKey>((ref, key) =>
    ref.watch(readerRepositoryProvider).word(key.articleId, key.sentenceId, key.surfaceForm),
    retry: _noRetry);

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
