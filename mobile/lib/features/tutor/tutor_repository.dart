import 'package:dio/dio.dart' show Dio;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../api/export.dart';
import '../../core/api_client.dart';
import 'chat_message.dart';

abstract class TutorRepository {
  /// Starts a conversation; with [articleId] the tutor opens with a question about the article, with [focus]
  /// (a mistake category such as CONJUGATION) with a practice question on it.
  Future<Conversation> start({int? articleId, String? focus});

  /// Sends the learner's text; returns the learner message (with corrections) and the tutor's answer.
  Future<(ChatMessage learner, ChatMessage tutor)> send(int conversationId, String text);
}

class ApiTutorRepository implements TutorRepository {
  ApiTutorRepository(this._dio);

  final Dio _dio;

  @override
  Future<Conversation> start({int? articleId, String? focus}) => apiCall(() async {
        final response = await _dio.post<Map<String, dynamic>>('/api/conversations',
            data: StartRequest(
              contentItemId: articleId,
              focusCategory: focus == null ? null : StartRequestFocusCategory.fromJson(focus),
            ).toJson());
        final view = ConversationView.fromJson(response.data!);
        return Conversation(
          id: view.id!,
          language: view.targetLanguage ?? '',
          articleTitle: view.articleTitle,
          focus: view.focusCategory,
          messages: [for (final m in view.messages ?? const <MessageView>[]) ?ChatMessage.fromApi(m)],
        );
      });

  @override
  Future<(ChatMessage, ChatMessage)> send(int conversationId, String text) => apiCall(() async {
        final response = await _dio.post<Map<String, dynamic>>('/api/conversations/$conversationId/messages',
            data: MessageRequest(text: text).toJson());
        final turn = TurnResult.fromJson(response.data!);
        return (ChatMessage.fromApi(turn.learner!)!, ChatMessage.fromApi(turn.tutor!)!);
      });
}

final tutorRepositoryProvider = Provider<TutorRepository>((ref) => ApiTutorRepository(ref.watch(dioProvider)));
