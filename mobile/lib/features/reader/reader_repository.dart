import 'package:dio/dio.dart' show Dio;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../api/export.dart';
import '../../core/api_client.dart';
import 'reader_article.dart';

/// Reader endpoints. Explanations come from the backend's AI (cached there too).
abstract class ReaderRepository {
  Future<ReaderArticle> article(int id);
  Future<WordMeaning> word(int articleId, int sentenceId, String surfaceForm);
  Future<SentenceExplanation> explainSentence(int articleId, int sentenceId);
  Future<ArticleSummary> summary(int articleId);

  /// POST /api/vocabulary. Throws ApiException 409 (already saved) or 422 (not a vocabulary word).
  Future<VocabularyWord> saveWord(SaveWordRequest request);
}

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
  Future<WordMeaning> word(int articleId, int sentenceId, String surfaceForm) => apiCall(() async =>
      WordMeaning.fromJson(await _post('/api/articles/$articleId/word',
          WordRequest(surfaceForm: surfaceForm, sentenceId: sentenceId).toJson())));

  @override
  Future<SentenceExplanation> explainSentence(int articleId, int sentenceId) => apiCall(() async =>
      SentenceExplanation.fromJson(await _post('/api/articles/$articleId/explain-sentence',
          ExplainSentenceRequest(sentenceId: sentenceId).toJson())));

  @override
  Future<ArticleSummary> summary(int articleId) =>
      apiCall(() async => ArticleSummary.fromJson(await _get('/api/articles/$articleId/summary')));

  @override
  Future<VocabularyWord> saveWord(SaveWordRequest request) =>
      apiCall(() async => VocabularyWord.fromJson(await _post('/api/vocabulary', request.toJson())));
}

final readerRepositoryProvider = Provider<ReaderRepository>((ref) => ApiReaderRepository(ref.watch(dioProvider)));
