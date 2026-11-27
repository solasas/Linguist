import 'package:dio/dio.dart' show Dio;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../api/export.dart';
import '../../core/api_client.dart';
import '../onboarding/profile_repository.dart';
import 'progress_data.dart';

abstract class ProgressRepository {
  /// tzOffsetMinutes: the device's UTC offset, so days follow the learner's calendar.
  Future<Progress> load({required String language, required int tzOffsetMinutes});
}

class ApiProgressRepository implements ProgressRepository {
  ApiProgressRepository(this._dio);

  final Dio _dio;

  @override
  Future<Progress> load({required String language, required int tzOffsetMinutes}) => apiCall(() async {
        final response = await _dio.get<Map<String, dynamic>>('/api/progress',
            queryParameters: {'lang': language, 'tzOffsetMinutes': tzOffsetMinutes});
        return Progress.fromApi(ProgressView.fromJson(response.data!));
      });
}

final progressRepositoryProvider =
    Provider<ProgressRepository>((ref) => ApiProgressRepository(ref.watch(dioProvider)));

Duration? _noRetry(int retryCount, Object error) => null;

/// Progress in the learner's target language. Refreshed when the Progress tab is opened.
final progressProvider = FutureProvider<Progress?>((ref) async {
  final profile = await ref.watch(profileProvider.future);
  if (profile == null) return null;
  return ref.read(progressRepositoryProvider).load(
        language: profile.targetLanguage,
        tzOffsetMinutes: DateTime.now().timeZoneOffset.inMinutes,
      );
}, retry: _noRetry);
