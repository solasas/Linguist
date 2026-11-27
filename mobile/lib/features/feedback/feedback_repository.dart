import 'package:dio/dio.dart' show Dio;
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../api/export.dart';
import '../../core/api_client.dart';
import '../../core/config.dart';

/// Kinds of feedback (API enum names).
enum FeedbackKind {
  bug('Bug', 'BUG'),
  idea('Idea', 'IDEA'),
  content('Content', 'CONTENT'),
  other('Other', 'OTHER');

  const FeedbackKind(this.label, this.api);

  final String label;
  final String api;
}

abstract class FeedbackRepository {
  /// screen: where the learner opened the form.
  Future<void> send({required FeedbackKind kind, required String message, String? screen});
}

class ApiFeedbackRepository implements FeedbackRepository {
  ApiFeedbackRepository(this._dio);

  final Dio _dio;

  @override
  Future<void> send({required FeedbackKind kind, required String message, String? screen}) => apiCall(() async {
        await _dio.post<Map<String, dynamic>>('/api/feedback',
            data: FeedbackRequest(
              category: FeedbackRequestCategory.fromJson(kind.api),
              message: message,
              screen: screen,
              appVersion: AppConfig.appVersion,
              platform: kIsWeb ? 'web' : defaultTargetPlatform.name,
            ).toJson());
      });
}

final feedbackRepositoryProvider =
    Provider<FeedbackRepository>((ref) => ApiFeedbackRepository(ref.watch(dioProvider)));
