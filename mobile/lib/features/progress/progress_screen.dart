import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/labels.dart';
import '../../core/widgets/error_view.dart';
import '../../core/widgets/snack.dart';
import '../../design/design.dart';
import '../onboarding/profile_repository.dart';
import 'progress_data.dart';
import 'progress_repository.dart';
import 'widgets/weak_spot_card.dart';
import 'widgets/week.dart';

/// Progress tab: streak, the week, the numbers, minutes a day and the most common mistake. Pull to refresh.
class ProgressScreen extends ConsumerWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(progressProvider);
    final language = ref.watch(profileProvider).value?.targetLanguage ?? '';
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: switch (progress) {
          AsyncValue(:final value?) => RefreshIndicator(
              onRefresh: () => refreshKeepingContent(context, () => ref.refresh(progressProvider.future),
                  fallback: "Couldn't refresh your progress. Please try again."),
              child: _Content(progress: value, language: language),
            ),
          AsyncError(:final error) when !progress.isLoading => ErrorView(
              error: error, fallback: 'Could not load your progress.', onRetry: () => ref.invalidate(progressProvider)),
          AsyncData() => Center(child: Text('Finish onboarding to see your progress.', style: Typo.bodyText)),
          _ => const Center(child: CircularProgressIndicator(strokeWidth: 2)),
        },
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const _Content({required this.progress, required this.language});

  final Progress progress;
  final String language;

  @override
  Widget build(BuildContext context) {
    final p = progress;
    final next = p.activeToday ? 'Come back tomorrow for ${p.streakDays + 1}' : 'Read today for ${p.streakDays + 1}';
    return ListView(
      key: const Key('progress-list'),
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(Space.screen, 24, Space.screen, 28),
      children: [
        Row(children: [
          Expanded(child: Label(['Your progress', if (language.isNotEmpty) languageName(language)].join(' · '))),
          if (p.cefrLevel != null)
            Text('${p.cefrLevel} (SELF-REPORTED)', semanticsLabel: '${languageName(language)} level: ${selfReportedLevel(p.cefrLevel!)}',
                style: Typo.label),
        ]),
        const SizedBox(height: 14),
        Semantics(
          label: '${p.streakDays}-day streak',
          excludeSemantics: true,
          child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.bottomLeft,
                child: Text('${p.streakDays}', key: const Key('streak-number'), style: Typo.streakNumber),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(p.streakDays == 1 ? 'day in\na row' : 'days in\na row', style: Typo.display(30, height: 1.0)),
                  const SizedBox(height: 6),
                  Text(next, key: const Key('streak-next'), style: Typo.body(15, color: Signal.textMuted)),
                ]),
              ),
            ),
          ]),
        ),
        if (p.week.isNotEmpty) ...[
          const SizedBox(height: 26),
          WeekStrip(days: p.week),
        ],
        const SizedBox(height: 26),
        StatStrip(big: true, cells: [
          StatCell(key: const Key('tile-saved'), label: 'words saved', value: '${p.wordsSaved}'),
          StatCell(key: const Key('tile-mastered'), label: 'you know well', value: '${p.wordsMastered}', color: Signal.success),
          StatCell(
            key: const Key('tile-due'),
            label: 'to practise →',
            value: '${p.wordsDue}',
            color: Signal.signal,
            onTap: p.wordsDue == 0 ? null : () => context.push('/review'),
          ),
        ]),
        StatStrip(big: true, cells: [
          StatCell(key: const Key('tile-lessons'), label: 'lessons, last 7 days', value: '${p.lessonsCompleted}'),
          StatCell(
            key: const Key('tile-score'),
            label: 'right answers, 7 days',
            value: p.averageLessonScore == null ? '—' : '${(p.averageLessonScore! * 100).round()}%',
          ),
        ]),
        if (p.week.isNotEmpty) ...[
          const SizedBox(height: 26),
          Row(children: [
            const Expanded(child: Label('Minutes a day')),
            Text('${p.weekMinutes} min this week', style: Typo.body(14, color: Signal.textMuted)),
          ]),
          const SizedBox(height: 18),
          MinutesChart(days: p.week),
        ],
        const SizedBox(height: 28),
        if (p.weakAreas.isEmpty)
          Text('No mistakes recorded in the last 14 days. Chat with the tutor to find your weak spots.',
              style: Typo.body(15, color: Signal.textMuted))
        else ...[
          WeakSpotCard(area: p.weakAreas.first, language: language),
          for (final a in p.weakAreas.skip(1)) ...[const SizedBox(height: 10), WeakSpotCard(area: a, language: language)],
        ],
      ],
    );
  }
}
