import 'package:linguist/api/export.dart';
import 'package:linguist/core/api_client.dart';
import 'package:linguist/features/tutor/chat_message.dart';
import 'package:linguist/features/tutor/tutor_repository.dart';

/// Answers like the backend: with an article the tutor opens; every learner message gets one correction
/// when it contains "habe gefahren".
class FakeTutorRepository implements TutorRepository {
  final starts = <int?>[];
  final focuses = <String?>[];
  final sent = <String>[];
  bool failStart = false;
  bool failNextSend = false;
  int _id = 100;

  @override
  Future<Conversation> start({int? articleId, String? focus}) async {
    starts.add(articleId);
    focuses.add(focus);
    if (failStart) {
      failStart = false;
      throw ApiException(status: 502, title: 'AI service error', detail: 'The AI service returned an invalid result.');
    }
    return Conversation(
      id: 7,
      language: 'de',
      articleTitle: articleId == null ? null : 'Bahn wird teurer',
      focus: focus,
      messages: focus != null
          ? const [ChatMessage(id: 2, fromLearner: false, text: 'Heute üben wir Verben.',
              followUp: 'Was hast du gestern gemacht?')]
          : articleId == null
          ? const []
          : const [ChatMessage(id: 1, fromLearner: false, text: 'Hallo! Wir sprechen über die Bahn.',
              followUp: 'Fährst du oft Zug?', translation: "Hi! We're talking about the railway. Do you often take the train?")],
    );
  }

  @override
  Future<(ChatMessage, ChatMessage)> send(int conversationId, String text) async {
    sent.add(text);
    if (failNextSend) {
      failNextSend = false;
      throw ApiException(status: 502, title: 'AI service error', detail: 'The tutor could not answer.');
    }
    final corrections = text.contains('habe gefahren')
        ? const [Correction(original: 'habe gefahren', corrected: 'bin gefahren',
            explanation: 'fahren uses sein.', category: CorrectionCategory.conjugation)]
        : const <Correction>[];
    return (
      ChatMessage(id: _id++, fromLearner: true, text: text, corrections: corrections),
      ChatMessage(id: _id++, fromLearner: false, text: 'Toll!', followUp: 'Wohin?'),
    );
  }

  int helps = 0;
  int simplers = 0;

  @override
  Future<TextWithTranslation> help(int conversationId) async {
    helps++;
    return const TextWithTranslation('Ja, jeden Tag.', 'Yes, every day.');
  }

  @override
  Future<TextWithTranslation> simpler(int conversationId) async {
    simplers++;
    return const TextWithTranslation('Fährst du Zug?', 'Do you take the train?');
  }
}
