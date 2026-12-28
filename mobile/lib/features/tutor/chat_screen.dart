import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/errors.dart';
import '../../core/labels.dart';
import '../../core/session_tracker.dart';
import '../../core/widgets/error_view.dart';
import '../../core/widgets/hindi_text.dart';
import '../../core/widgets/skeleton.dart';
import '../../core/widgets/snack.dart';
import '../../design/design.dart';
import '../reader/reader_settings.dart';
import '../reader/speech.dart';
import 'chat_controller.dart';
import 'chat_message.dart';
import 'tutor_repository.dart';
import 'widgets/chat_input.dart';
import 'widgets/learner_bubble.dart';
import 'widgets/tutor_bubble.dart';

/// The tutor's name in the app.
const tutorName = 'Lena';

/// Input hint per target language.
const replyHints = {'de': 'Answer in German…', 'fr': 'Answer in French…', 'hi': 'Answer in Hindi…'};

/// Text chat with the tutor, about an article ([articleId]), practising one kind of mistake ([focus]), or free.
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
    final subtitle = title != null
        ? 'Practising: talking about the news'
        : practising != null
            ? 'Practising: ${mistakeCategoryLabel(practising).toLowerCase()}'
            : 'Free conversation';
    return SessionScope(
      kind: SessionKind.chat,
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(Space.screen, 12, Space.screen, 12),
              child: Row(children: [
                if (context.canPop()) ...[
                  SquareIconButton(icon: Icons.arrow_back, align: Alignment.centerLeft, tooltip: 'Back', onPressed: () => context.pop()),
                  const SizedBox(width: 12),
                ],
                Container(
                  width: 38,
                  height: 38,
                  decoration: const BoxDecoration(color: Signal.paper, shape: BoxShape.circle),
                  alignment: Alignment.center,
                  child: Text(tutorName[0], style: Typo.display(17, width: 90, color: Signal.ink)),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(tutorName, style: Typo.body(16, weight: 600)),
                    Text(subtitle, key: const Key('chat-subject'), style: Typo.label),
                  ]),
                ),
              ]),
            ),
            const Hairline(),
            if (title != null)
              Padding(
                padding: const EdgeInsets.only(top: 14),
                child: Label('About: ${ref.shown(title)}', textAlign: TextAlign.center),
              ),
            Expanded(
              child: switch (chat) {
                AsyncError(:final error) when !chat.isLoading => ErrorView(
                    error: error, fallback: 'Could not start the conversation.', onRetry: () => ref.invalidate(provider)),
                AsyncData(:final value) => _Chat(target: (articleId: articleId, focus: focus), state: value),
                _ => const Padding(padding: EdgeInsets.all(Space.screen), child: Skeleton(lines: 3)),
              },
            ),
          ]),
        ),
      ),
    );
  }
}

class _Chat extends ConsumerStatefulWidget {
  const _Chat({required this.target, required this.state});

  final ChatTarget target;
  final ChatState state;

  @override
  ConsumerState<_Chat> createState() => _ChatState();
}

class _ChatState extends ConsumerState<_Chat> {
  final _input = TextEditingController();
  bool _translations = true;
  bool _assisting = false;
  TextWithTranslation? _hint;
  final _simpler = <int, ({String text, String translation})>{};

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  ChatMessage? get _lastTutor => widget.state.messages.where((m) => !m.fromLearner).lastOrNull;

  Future<void> _help() async {
    setState(() => _assisting = true);
    try {
      final hint = await ref.read(tutorRepositoryProvider).help(widget.state.conversation.id);
      if (mounted) setState(() => _hint = hint);
    } catch (e) {
      if (mounted) showErrorSnack(context, e, fallback: friendlyMessage(e, fallback: "Couldn't get a hint. Please try again."));
    } finally {
      if (mounted) setState(() => _assisting = false);
    }
  }

  Future<void> _simplify() async {
    final last = _lastTutor;
    if (last == null) return;
    setState(() => _assisting = true);
    try {
      final simpler = await ref.read(tutorRepositoryProvider).simpler(widget.state.conversation.id);
      if (mounted) setState(() => _simpler[last.id] = (text: simpler.text, translation: simpler.translation));
    } catch (e) {
      if (mounted) showErrorSnack(context, e, fallback: "Couldn't make it simpler. Please try again.");
    } finally {
      if (mounted) setState(() => _assisting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final controller = ref.read(chatControllerProvider(widget.target).notifier);
    final language = state.conversation.language;
    final pending = state.sending;
    final hasTutor = _lastTutor != null;
    final shownHint = ref.shown(_hint?.text ?? '');
    final items = <Widget>[
      if (pending != null) const Padding(padding: EdgeInsets.only(right: 120), child: Skeleton(lines: 2)),
      if (pending != null) LearnerBubble(message: ChatMessage(id: -1, fromLearner: true, text: pending), pending: true),
      for (final m in state.messages.reversed)
        m.fromLearner
            ? LearnerBubble(key: Key('message-${m.id}'), message: m)
            : TutorBubble(
                key: Key('message-${m.id}'),
                message: m,
                showTranslation: _translations,
                simpler: _simpler[m.id],
                onPlay: () => ref
                    .read(speechProvider)
                    .speak(m.spokenText, language: language, speed: ref.read(readerSettingsProvider).speed)
                    .catchError((Object e) {
                  if (context.mounted) showErrorSnack(context, e, fallback: "Read-aloud isn't available on this device.");
                }),
              ),
    ];
    return Column(children: [
      Expanded(
        child: state.messages.isEmpty && pending == null
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Text('Say hello in ${languageName(language)} to start.', textAlign: TextAlign.center,
                      style: Typo.body(16, color: Signal.textMuted)),
                ),
              )
            : ListView.separated(
                key: const Key('chat-list'),
                reverse: true,
                padding: const EdgeInsets.fromLTRB(Space.screen, 16, Space.screen, 12),
                itemCount: items.length,
                separatorBuilder: (_, _) => const SizedBox(height: 14),
                itemBuilder: (_, i) => items[i],
              ),
      ),
      if (state.sendError != null)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Space.screen),
          child: Row(children: [
            Expanded(child: Text(state.sendError!, style: Typo.body(14, color: Signal.error))),
            TextButton(
              key: const Key('chat-retry'),
              onPressed: () => controller.send(state.failedText ?? ''),
              child: const Text('Retry'),
            ),
          ]),
        ),
      if (_hint != null)
        Container(
          key: const Key('answer-hint'),
          margin: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, 10),
          padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
          decoration: const BoxDecoration(color: Signal.paper, borderRadius: Corners.card),
          child: Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Label('You could say', color: Signal.textOnPaperMuted),
                const SizedBox(height: 4),
                HindiText(_hint!.text, style: Typo.body(17, weight: 600, color: Signal.textOnPaper)),
                ScriptLine(_hint!.text, style: Typo.body(15, color: Signal.textOnPaperSoft)),
                Text(_hint!.translation, style: Typo.body(14, color: Signal.textOnPaperMuted)),
              ]),
            ),
            TextButton(
              key: const Key('use-hint'),
              style: TextButton.styleFrom(foregroundColor: Signal.textOnPaper),
              onPressed: () => setState(() {
                _input.text = shownHint;
                _hint = null;
              }),
              child: const Text('Use it'),
            ),
          ]),
        ),
      Container(
        decoration: const BoxDecoration(border: Border(top: BorderSide(color: Signal.rule))),
        padding: EdgeInsets.fromLTRB(Space.screen, 12, Space.screen, 12 + MediaQuery.paddingOf(context).bottom),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(children: [
              OutlineChip(
                key: const Key('help-answer'),
                label: 'Help me answer',
                onPressed: hasTutor && !_assisting ? _help : null,
              ),
              const SizedBox(width: 8),
              OutlineChip(
                key: const Key('say-simpler'),
                label: 'Say it simpler',
                onPressed: hasTutor && !_assisting ? _simplify : null,
              ),
              const SizedBox(width: 8),
              OutlineChip(
                key: const Key('toggle-translations'),
                label: 'Translate',
                selected: _translations,
                onPressed: () => setState(() => _translations = !_translations),
              ),
            ]),
          ),
          const SizedBox(height: 10),
          ChatInput(
            controller: _input,
            enabled: pending == null,
            hint: replyHints[language],
            onSend: (text) {
              setState(() => _hint = null);
              controller.send(text);
            },
          ),
        ]),
      ),
    ]);
  }
}
