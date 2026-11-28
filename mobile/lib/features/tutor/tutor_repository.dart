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

  /// "Help me answer": an answer the learner could give to the tutor's last message, with its translation.
  Future<TextWithTranslation> help(int conversationId);

  /// "Say it simpler": the tutor's last message in easier words, with its translation.
  Future<TextWithTranslation> simpler(int conversationId);
}

class TextWithTranslation {
  const TextWithTranslation(this.text, this.translation);

  final String text;
  final String translation;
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

  @override
  Future<TextWithTranslation> help(int conversationId) => apiCall(() async {
        final response = await _dio.post<Map<String, dynamic>>('/api/conversations/$conversationId/help');
        final hint = HintView.fromJson(response.data!);
        return TextWithTranslation(hint.answer ?? '', hint.translation ?? '');
      });

  @override
  Future<TextWithTranslation> simpler(int conversationId) => apiCall(() async {
        final response = await _dio.post<Map<String, dynamic>>('/api/conversations/$conversationId/simpler');
        final simpler = SimplerView.fromJson(response.data!);
        return TextWithTranslation(simpler.text ?? '', simpler.translation ?? '');
      });
}

final tutorRepositoryProvider = Provider<TutorRepository>((ref) => ApiTutorRepository(ref.watch(dioProvider)));
