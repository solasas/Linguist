import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../api/export.dart';
import '../../../core/widgets/hindi_text.dart';
import '../../../design/design.dart';
import '../reader_providers.dart';

/// The same story from several sources, easiest for this learner first. Shows nothing while loading, without other
/// versions, or when they can't be loaded: the article itself is what the learner came for.
class StoryLadder extends ConsumerWidget {
  const StoryLadder({super.key, required this.articleId, required this.onOpen, this.onPaper = false});

  final int articleId;
  final ValueChanged<int> onOpen;
  final bool onPaper;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final versions = ref.watch(versionsProvider(articleId)).value ?? const [];
    if (versions.length < 2) return const SizedBox.shrink();
    final next = nextVersion(versions, articleId)?.id;
    final muted = onPaper ? Signal.textOnPaperMuted : Signal.textMuted;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text('Easiest for you first. Read the next one to see how another source tells it.',
          style: Typo.body(14, height: 1.45, color: muted)),
      const SizedBox(height: 6),
      for (final v in versions)
        _Version(
          version: v,
          status: v.id == articleId ? "You're here" : v.id == next ? 'Next' : v.opened == true ? 'Read' : null,
          onTap: v.id == articleId ? null : () => onOpen(v.id!),
          onPaper: onPaper,
        ),
    ]);
  }
}

/// The step up from this article: the first harder version the learner has not opened.
StoryVersion? nextVersion(List<StoryVersion> versions, int articleId) => versions
    .skipWhile((v) => v.id != articleId).skip(1)
    .where((v) => v.opened != true).firstOrNull;

class _Version extends StatelessWidget {
  const _Version({required this.version, required this.status, required this.onTap, required this.onPaper});

  final StoryVersion version;
  final String? status;
  final VoidCallback? onTap;
  final bool onPaper;

  @override
  Widget build(BuildContext context) {
    final color = onPaper ? Signal.textOnPaper : Signal.text;
    final muted = onPaper ? Signal.textOnPaperMuted : Signal.textMuted;
    final words = version.newWordCount ?? 0;
    final meta = [
      '${version.knownPercent ?? 100}% known',
      if (words > 0) '$words new ${words == 1 ? 'word' : 'words'}',
      '${version.readingMinutes ?? 1} min',
    ].join(' · ');
    return Semantics(
      button: onTap != null,
      child: InkWell(
        key: Key('version-${version.id}'),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(border: Border(bottom: BorderSide(color: onPaper ? Signal.paperRule : Signal.rule))),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Row(children: [
              Expanded(child: Text(version.source ?? '', style: Typo.body(14, weight: 700, color: color))),
              if (status != null)
                Text(status!, style: Typo.body(13, weight: status == 'Next' ? 700 : 400,
                    color: status == 'Next' && !onPaper ? Signal.signal : status == 'Next' ? color : muted)),
            ]),
            const SizedBox(height: 4),
            HindiText(version.title ?? '', sentence: true, maxLines: 2, overflow: TextOverflow.ellipsis,
                style: Typo.body(16, height: 1.35, color: color)),
            const SizedBox(height: 4),
            Text(meta, style: Typo.body(13, color: muted)),
          ]),
        ),
      ),
    );
  }
}
