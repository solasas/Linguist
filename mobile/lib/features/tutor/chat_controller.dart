import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/errors.dart';
import '../onboarding/profile_repository.dart';
import 'chat_message.dart';
import 'tutor_repository.dart';

class ChatState {
  const ChatState({
    required this.conversation,
    required this.messages,
    this.sending,
    this.sendError,
    this.failedText,
  });

  final Conversation conversation;
  final List<ChatMessage> messages;
  final String? sending; // the learner's text while the tutor answers
  final String? sendError;
  final String? failedText; // kept after a failed send, for Retry

  ChatState copyWith({
    List<ChatMessage>? messages,
    String? Function()? sending,
    String? Function()? sendError,
    String? Function()? failedText,
  }) =>
      ChatState(
        conversation: conversation,
        messages: messages ?? this.messages,
        sending: sending != null ? sending() : this.sending,
        sendError: sendError != null ? sendError() : this.sendError,
        failedText: failedText != null ? failedText() : this.failedText,
      );
}

/// What a chat is about: an article, a mistake category to practise, or neither (free conversation).
typedef ChatTarget = ({int? articleId, String? focus});

/// A chat with the tutor; a new conversation is started for each [ChatTarget] opened.
class ChatController extends AsyncNotifier<ChatState> {
  ChatController(this.target);

  final ChatTarget target;

  @override
  Future<ChatState> build() async {
    // the Tutor tab stays open: start over when the learner switches language
    if (target.articleId == null) await ref.watch(currentLanguageProvider.future);
    final conversation =
        await ref.read(tutorRepositoryProvider).start(articleId: target.articleId, focus: target.focus);
    return ChatState(conversation: conversation, messages: conversation.messages);
  }

  /// Sends a message; on failure the text is kept in [ChatState.failedText] for Retry.
  Future<void> send(String text) async {
    final s = state.value;
    final trimmed = text.trim();
    if (s == null || trimmed.isEmpty || s.sending != null) return;
    state = AsyncData(s.copyWith(sending: () => trimmed, sendError: () => null, failedText: () => null));
    try {
      final (learner, tutor) = await ref.read(tutorRepositoryProvider).send(s.conversation.id, trimmed);
      state = AsyncData(state.requireValue.copyWith(
          messages: [...state.requireValue.messages, learner, tutor], sending: () => null));
    } catch (e) {
      state = AsyncData(state.requireValue.copyWith(
          sending: () => null,
          failedText: () => trimmed,
          sendError: () => friendlyMessage(e, fallback: 'Could not send your message. Try again.')));
    }
  }
}

Duration? _noRetry(int retryCount, Object error) => null;

final chatControllerProvider =
    AsyncNotifierProvider.autoDispose.family<ChatController, ChatState, ChatTarget>(ChatController.new,
        retry: _noRetry);
