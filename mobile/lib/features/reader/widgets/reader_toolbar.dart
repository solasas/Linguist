import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/labels.dart';
import '../reader_settings.dart';
import 'text_size_menu.dart';

/// Summary, translation mode and text size.
class ReaderToolbar extends ConsumerWidget {
  const ReaderToolbar({super.key, required this.language, required this.onSummary});

  final String language;
  final VoidCallback onSummary;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(readerSettingsProvider);
    final controller = ref.read(readerSettingsProvider.notifier);
    return Material(
      color: Theme.of(context).colorScheme.surfaceContainer,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Row(
          children: [
            TextButton.icon(
              key: const Key('summary'),
              onPressed: onSummary,
              icon: const Icon(Icons.summarize_outlined),
              label: const Text('Summary'),
            ),
            const Spacer(),
            Flexible(
              child: Text(
                settings.showTranslations ? 'With translation' : '${languageName(language)} only',
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Switch(
              key: const Key('translation-mode'),
              value: settings.showTranslations,
              onChanged: controller.setShowTranslations,
            ),
            TextSizeMenu(scale: settings.textScale, onSelected: controller.setTextScale),
          ],
        ),
      ),
    );
  }
}
