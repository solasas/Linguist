import 'package:dio/dio.dart' show Dio;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../api/export.dart';
import '../../core/api_client.dart';
import 'reader_article.dart';

/// Reader endpoints. Explanations come from the backend's AI (cached there too).
abstract class ReaderRepository {
  Future<ReaderArticle> article(int id);

  /// The same story from several sources, easiest for the learner first, [id] included; empty when only one has it.
  Future<List<StoryVersion>> versions(int id);

  /// Easier versions by sentence id, at most [easierBatch] at a time; sentences without a good one are missing.
  Future<Map<int, EasierSentence>> easier(int articleId, List<int> sentenceIds);

  /// [easierKey]: the word is from the easier version of the sentence.
  Future<WordMeaning> word(int articleId, int sentenceId, String surfaceForm, {String? easierKey});
  Future<SentenceExplanation> explainSentence(int articleId, int sentenceId);
  Future<ArticleSummary> summary(int articleId);

  /// Sentences seen and words tapped, for the word predictions. Kept only if the learner shares them.
  Future<void> recordReading(int articleId, ReadingRequest request);

  /// POST /api/vocabulary. Throws ApiException 409 (already saved) or 422 (not a vocabulary word).
  Future<VocabularyWord> saveWord(SaveWordRequest request);

  /// "I know this word": it stops counting as new. Throws ApiException 422 (not a vocabulary word).
  Future<void> knowWord(SaveWordRequest request);
}

const easierBatch = 5;

class ApiReaderRepository implements ReaderRepository {
  ApiReaderRepository(this._dio);

  final Dio _dio;

  Future<Map<String, dynamic>> _get(String path) async => (await _dio.get<Map<String, dynamic>>(path)).data!;

  Future<Map<String, dynamic>> _post(String path, [Object? body]) async =>
      (await _dio.post<Map<String, dynamic>>(path, data: body)).data!;

  @override
  Future<ReaderArticle> article(int id) =>
      apiCall(() async => ReaderArticle.fromApi(ArticleView.fromJson(await _get('/api/articles/$id'))));

  @override
  Future<List<StoryVersion>> versions(int id) => apiCall(() async {
        final list = StoryVersionList.fromJson(await _get('/api/articles/$id/versions'));
        return [for (final v in list.versions ?? const <StoryVersion>[]) if (v.id != null && v.title != null) v];
      });

  @override
  Future<Map<int, EasierSentence>> easier(int articleId, List<int> sentenceIds) => apiCall(() async =>
      easierFromApi(EasierView.fromJson(
          await _post('/api/articles/$articleId/easier', EasierRequest(sentenceIds: sentenceIds).toJson()))));

  @override
  Future<WordMeaning> word(int articleId, int sentenceId, String surfaceForm, {String? easierKey}) => apiCall(() async =>
      WordMeaning.fromJson(await _post('/api/articles/$articleId/word',
          WordRequest(surfaceForm: surfaceForm, sentenceId: sentenceId, easierKey: easierKey).toJson())));

  @override
  Future<SentenceExplanation> explainSentence(int articleId, int sentenceId) => apiCall(() async =>
      SentenceExplanation.fromJson(await _post('/api/articles/$articleId/explain-sentence',
          ExplainSentenceRequest(sentenceId: sentenceId).toJson())));

  @override
  Future<ArticleSummary> summary(int articleId) =>
      apiCall(() async => ArticleSummary.fromJson(await _get('/api/articles/$articleId/summary')));

  @override
  Future<void> recordReading(int articleId, ReadingRequest request) =>
      apiCall(() async => _dio.post<void>('/api/articles/$articleId/reading', data: request.toJson()));

  @override
  Future<VocabularyWord> saveWord(SaveWordRequest request) =>
      apiCall(() async => VocabularyWord.fromJson(await _post('/api/vocabulary', request.toJson())));

  @override
  Future<void> knowWord(SaveWordRequest request) =>
      apiCall(() async => _dio.post<void>('/api/vocabulary/known', data: request.toJson()));
}

final readerRepositoryProvider = Provider<ReaderRepository>((ref) => ApiReaderRepository(ref.watch(dioProvider)));
