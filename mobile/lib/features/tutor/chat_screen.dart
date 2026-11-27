import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:go_router/go_router.dart';

import '../../core/labels.dart';
import '../../core/session_tracker.dart';
import '../../core/widgets/error_view.dart';
import '../../core/widgets/snack.dart';
import '../../core/widgets/skeleton.dart';
import '../../design/design.dart';
import '../onboarding/profile_repository.dart';
import '../reader/reader_settings.dart';
import '../reader/speech.dart';
import 'chat_controller.dart';
import 'chat_message.dart';
import 'widgets/chat_input.dart';
import 'widgets/learner_bubble.dart';
import 'widgets/tutor_bubble.dart';

/// Input hint per target language.
const replyHints = {'de': 'Antworte auf Deutsch…', 'fr': 'Réponds en français…'};

/// Text chat with the AI tutor, about an article ([articleId]) or free conversation.
class ChatScreen extends ConsumerWidget {
  const ChatScreen({super.key, this.articleId, this.focus});

  final int? articleId;
  final String? focus; // mistake category to practise

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = chatControllerProvider((articleId: articleId, focus: focus));
    final chat = ref.watch(provider);
    final title = chat.value?.conversation.articleTitle;
    final practising = chat.value?.conversation.focus ?? focus;
    final profile = ref.watch(profileProvider).value;
    final language = chat.value?.conversation.language ?? profile?.targetLanguage;
    final subject = title != null
        ? 'On: $title'
        : practising != null
        ? 'Practise: ${mistakeCategoryLabel(practising)}'
        : 'Free conversation';
    final meta = [
      subject,
      if (language != null) [languageName(language), if (profile?.cefrLevel != null) profile!.cefrLevel].join(' '),
    ].join(' · ');
    return SessionScope(
      kind: SessionKind.chat,
      child: Scaffold(
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(6, 8, Space.screenX, 12),
                child: Row(
                  children: [
                    IconButton(
                      tooltip: 'Back',
                      onPressed: () => context.pop(),
                      icon: const Icon(Icons.chevron_left, size: 30, color: Palette.ink),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text.rich(
                            const TextSpan(
                              children: [
                                TextSpan(text: 'In '),
                                TextSpan(
                                  text: 'conversation',
                                  style: TextStyle(fontStyle: FontStyle.italic),
                                ),
                              ],
                            ),
                            style: Typo.headlineM.copyWith(fontSize: 34),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            meta.toUpperCase(),
                            key: const Key('chat-subject'),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            semanticsLabel: meta,
                            style: Typo.micro.copyWith(fontSize: 11, letterSpacing: 1.8),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(height: 1.5, color: Palette.ruleStrong),
              Expanded(
                child: switch (chat) {
                  AsyncError(:final error) when !chat.isLoading => ErrorView(
                    error: error,
                    fallback: 'Could not start the conversation.',
                    onRetry: () => ref.invalidate(provider),
                  ),
                  AsyncData(:final value) => _Chat(target: (articleId: articleId, focus: focus), state: value),
                  _ => const Padding(padding: EdgeInsets.all(24), child: Skeleton(lines: 3)),
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Chat extends ConsumerWidget {
  const _Chat({required this.target, required this.state});

  final ChatTarget target;
  final ChatState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(chatControllerProvider(target).notifier);
    final language = state.conversation.language;
    final pending = state.sending;
    // newest at the bottom: a reversed list keeps the latest message in view
    final items = <Widget>[
      if (pending != null) const Padding(padding: EdgeInsets.only(right: 120), child: Skeleton(lines: 2)),
      if (pending != null) LearnerBubble(message: ChatMessage(id: -1, fromLearner: true, text: pending), pending: true),
      for (final m in state.messages.reversed)
        m.fromLearner
            ? LearnerBubble(key: Key('message-${m.id}'), message: m)
            : TutorBubble(
                key: Key('message-${m.id}'),
                message: m,
                onPlay: () => ref
                    .read(speechProvider)
                    .speak(m.spokenText, language: language, speed: ref.read(readerSettingsProvider).speed)
                    .catchError((Object e) {
                      if (context.mounted) {
                        showErrorSnack(context, e, fallback: "Read-aloud isn't available on this device.");
                      }
                    }),
              ),
    ];
    return Column(
      children: [
        Expanded(
          child: state.messages.isEmpty && pending == null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('Your turn.', style: Typo.headlineM.copyWith(fontStyle: FontStyle.italic)),
                        const SizedBox(height: 8),
                        Text(
                          'Say hello in ${languageName(language)} to start.',
                          textAlign: TextAlign.center,
                          style: Typo.body,
                        ),
                      ],
                    ),
                  ),
                )
              : ListView.separated(
                  key: const Key('chat-list'),
                  reverse: true,
                  padding: const EdgeInsets.fromLTRB(Space.screenX, 20, Space.screenX, 12),
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 24),
                  itemBuilder: (_, i) => items[i],
                ),
        ),
        if (state.sendError != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: Text(state.sendError!, style: Typo.body.copyWith(color: Palette.vermilionText)),
                ),
                TextButton(
                  key: const Key('chat-retry'),
                  onPressed: () => controller.send(state.failedText ?? ''),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ChatInput(enabled: pending == null, onSend: controller.send, hint: replyHints[language]),
      ],
    );
  }
}
