import 'package:linguist/core/api_client.dart';
import 'package:linguist/features/feedback/feedback_repository.dart';

class FakeFeedbackRepository implements FeedbackRepository {
  final sent = <({FeedbackKind kind, String message, String? screen})>[];
  Object? failNext;

  @override
  Future<void> send({required FeedbackKind kind, required String message, String? screen}) async {
    final error = failNext;
    if (error != null) {
      failNext = null;
      throw error;
    }
    sent.add((kind: kind, message: message, screen: screen));
  }
}

final rateLimited = ApiException(status: 429, title: 'Too many requests',
    detail: "You're going a bit fast. Please wait 20 seconds and try again.");
