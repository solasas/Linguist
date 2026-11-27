import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/widgets/error_view.dart';
import '../../core/widgets/snack.dart';
import '../onboarding/profile_repository.dart';
import 'progress_repository.dart';
import 'widgets/articles_chart.dart';
import 'widgets/stat_tiles.dart';
import 'widgets/streak_header.dart';
import 'widgets/weak_areas_list.dart';

/// Progress tab: streak, stats, articles per day and weak areas. Pull to refresh.
class ProgressScreen extends ConsumerWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(progressProvider);
    final language = ref.watch(profileProvider).value?.targetLanguage ?? '';
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Progress')),
      body: switch (progress) {
        AsyncValue(:final value?) => RefreshIndicator(
            onRefresh: () => refreshKeepingContent(context, () => ref.refresh(progressProvider.future),
                fallback: "Couldn't refresh your progress. Please try again."),
            child: ListView(
              key: const Key('progress-list'),
              padding: const EdgeInsets.all(12),
              children: [
                StreakHeader(progress: value, language: language),
                const SizedBox(height: 8),
                StatTiles(progress: value),
                const SizedBox(height: 16),
                Text('Articles read (last 14 days)', style: text.titleMedium),
                const SizedBox(height: 12),
                ArticlesChart(days: value.articlesPerDay),
                const SizedBox(height: 16),
                Text('Weak areas', style: text.titleMedium),
                WeakAreasList(areas: value.weakAreas),
              ],
            ),
          ),
        AsyncError(:final error) when !progress.isLoading => ErrorView(
            error: error,
            fallback: 'Could not load your progress.',
            onRetry: () => ref.invalidate(progressProvider),
          ),
        AsyncData() => const Center(child: Text('Finish onboarding to see your progress.')),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}
