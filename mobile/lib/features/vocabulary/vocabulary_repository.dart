import 'package:dio/dio.dart' show Dio;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../api/export.dart';
import '../../core/api_client.dart';
import '../onboarding/profile_repository.dart';
import 'vocab_word.dart';

abstract class VocabularyRepository {
  /// dueOnly: GET /api/vocabulary?status=DUE, else ALL; [language] limits it to one language.
  Future<VocabList> list({bool dueOnly = false, String? language});
  Future<void> review(int id, ReviewGrade grade);
}

class ApiVocabularyRepository implements VocabularyRepository {
  ApiVocabularyRepository(this._dio);

  final Dio _dio;

  @override
  Future<VocabList> list({bool dueOnly = false, String? language}) => apiCall(() async {
        final response = await _dio.get<Map<String, dynamic>>('/api/vocabulary',
            queryParameters: {'status': dueOnly ? 'DUE' : 'ALL', 'lang': ?language});
        final list = VocabularyList.fromJson(response.data!);
        return VocabList(
          words: [for (final w in list.words ?? const <VocabularyWord>[]) ?VocabWord.fromApi(w)],
          dueCount: list.dueCount ?? 0,
        );
      });

  @override
  Future<void> review(int id, ReviewGrade grade) => apiCall(() async {
        await _dio.post<Map<String, dynamic>>('/api/vocabulary/$id/review',
            data: ReviewRequest(grade: grade.grade).toJson());
      });
}

final vocabularyRepositoryProvider =
    Provider<VocabularyRepository>((ref) => ApiVocabularyRepository(ref.watch(dioProvider)));

Duration? _noRetry(int retryCount, Object error) => null;

/// Every saved word in the current language (the Words tab). Invalidated after saving a word or finishing a review.
final vocabularyProvider = FutureProvider<VocabList>(
    (ref) async =>
        ref.watch(vocabularyRepositoryProvider).list(language: await ref.watch(currentLanguageProvider.future)),
    retry: _noRetry);
