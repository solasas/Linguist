import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/widgets/error_view.dart';
import '../../core/widgets/snack.dart';
import '../../design/design.dart';
import '../onboarding/profile_repository.dart';
import 'progress_repository.dart';
import 'widgets/activity_strip.dart';
import 'widgets/stat_tiles.dart';
import 'widgets/streak_header.dart';
import 'widgets/weak_areas_list.dart';

/// Progress tab: streak, the numbers, articles per day and weak spots. Pull to refresh.
class ProgressScreen extends ConsumerWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(progressProvider);
    final language = ref.watch(profileProvider).value?.targetLanguage ?? '';
    return Scaffold(
      body: switch (progress) {
        AsyncValue(:final value?) => AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.light, // the ink header sits under the status bar
          child: RefreshIndicator(
            color: Palette.ink,
            onRefresh: () => refreshKeepingContent(
              context,
              () => ref.refresh(progressProvider.future),
              fallback: "Couldn't refresh your progress. Please try again.",
            ),
            child: ListView(
              key: const Key('progress-list'),
              padding: const EdgeInsets.only(bottom: Space.underNav),
              children: [
                StreakHeader(progress: value, language: language),
                Padding(
                  padding: const EdgeInsets.fromLTRB(Space.screenX, 26, Space.screenX, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      StatTiles(progress: value),
                      const SizedBox(height: 22),
                      ActivityStrip(key: const Key('articles-strip'), days: value.articlesPerDay),
                      const SizedBox(height: 26),
                      WeakAreasList(areas: value.weakAreas),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        AsyncError(:final error) when !progress.isLoading => SafeArea(
          child: ErrorView(
            error: error,
            fallback: 'Could not load your progress.',
            onRetry: () => ref.invalidate(progressProvider),
          ),
        ),
        AsyncData() => Center(child: Text('Finish onboarding to see your progress.', style: Typo.body)),
        _ => const Center(child: CircularProgressIndicator(color: Palette.ink, strokeWidth: 2)),
      },
    );
  }
}
