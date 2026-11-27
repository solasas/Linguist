import 'package:dio/dio.dart' show Dio;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../api/export.dart';
import '../../core/api_client.dart';
import 'lesson_data.dart';

abstract class LessonRepository {
  /// POST /api/articles/{id}/lesson: the learner's lesson, generated the first time.
  Future<LessonData> start(int articleId);

  /// Instant feedback for one multiple-choice answer.
  Future<QuestionCheck> check(int lessonId, int questionIndex, int chosenIndex);

  /// Saves vocabulary card [index]; throws ApiException 409 (already saved) or 422.
  Future<void> saveWord(int lessonId, int index);

  /// Grades the attempt on the server. questions: chosen option per question; blanks: typed words.
  Future<AttemptResult> submit(int lessonId, {required List<int> questions, required List<String> blanks});
}

class ApiLessonRepository implements LessonRepository {
  ApiLessonRepository(this._dio);

  final Dio _dio;

  Future<Map<String, dynamic>> _post(String path, [Object? body]) async =>
      (await _dio.post<Map<String, dynamic>>(path, data: body)).data!;

  @override
  Future<LessonData> start(int articleId) =>
      apiCall(() async => LessonData.fromApi(LessonView.fromJson(await _post('/api/articles/$articleId/lesson'))));

  @override
  Future<QuestionCheck> check(int lessonId, int questionIndex, int chosenIndex) => apiCall(() async =>
      QuestionCheck.fromJson(await _post('/api/lessons/$lessonId/questions/$questionIndex/check',
          CheckRequest(chosenIndex: chosenIndex).toJson())));

  @override
  Future<void> saveWord(int lessonId, int index) =>
      apiCall(() async => _post('/api/lessons/$lessonId/vocabulary/$index'));

  @override
  Future<AttemptResult> submit(int lessonId, {required List<int> questions, required List<String> blanks}) =>
      apiCall(() async => AttemptResult.fromJson(await _post('/api/lessons/$lessonId/attempt',
          {'answers': Answers(questions: questions, fillInBlank: blanks).toJson()})));
}

final lessonRepositoryProvider = Provider<LessonRepository>((ref) => ApiLessonRepository(ref.watch(dioProvider)));
