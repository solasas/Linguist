import '../../api/export.dart';

/// One chat bubble. Learner messages carry the tutor's corrections; tutor messages a follow-up question.
class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.fromLearner,
    required this.text,
    this.corrections = const [],
    this.followUp,
    this.translation,
  });

  final int id;
  final bool fromLearner;
  final String text;
  final List<Correction> corrections;
  final String? followUp;
  final String? translation; // tutor messages: reply and follow-up in the explanation language

  /// What the tutor's play button reads.
  String get spokenText => [text, if (followUp != null && followUp!.isNotEmpty) followUp!].join(' ');

  static ChatMessage? fromApi(MessageView m) {
    final id = m.id;
    final text = m.text;
    if (id == null || text == null) return null;
    return ChatMessage(
      id: id,
      fromLearner: m.role == 'LEARNER',
      text: text,
      corrections: m.corrections ?? const [],
      followUp: m.followUp,
      translation: m.translation,
    );
  }
}

class Conversation {
  const Conversation({
    required this.id,
    required this.language,
    required this.messages,
    this.articleTitle,
    this.focus,
  });

  final int id;
  final String language; // BCP 47
  final String? articleTitle;
  final String? focus; // mistake category this chat practises
  final List<ChatMessage> messages;
}
