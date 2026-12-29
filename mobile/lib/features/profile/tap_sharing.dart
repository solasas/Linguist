import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/widgets/snack.dart';
import '../../design/design.dart';
import '../onboarding/profile_repository.dart';

/// The learner's choice to have their reading recorded for word predictions. Off unless they turn it on.
class TapSharing extends ConsumerStatefulWidget {
  const TapSharing({super.key, required this.on});

  final bool on;

  @override
  ConsumerState<TapSharing> createState() => _TapSharingState();
}

class _TapSharingState extends ConsumerState<TapSharing> {
  bool _saving = false;

  Future<void> _toggle() async {
    setState(() => _saving = true);
    try {
      await ref.read(profileRepositoryProvider).setTapSharing(!widget.on);
      ref.invalidate(profileProvider);
      await ref.read(profileProvider.future);
    } catch (e) {
      if (mounted) showErrorSnack(context, e, fallback: "That couldn't be changed. Please try again.");
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) => Semantics(
        enabled: !_saving,
        toggled: widget.on,
        child: InkWell(
          key: const Key('tap-sharing'),
          onTap: _saving ? null : _toggle,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: Space.rowY),
            decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Signal.rule))),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Help predict new words', style: Typo.body(16, weight: 500)),
                  const SizedBox(height: 4),
                  Text(
                    'Records which sentences you see and which words you look up, to predict the words you and other '
                    'learners will need. Turning it off deletes what was recorded.',
                    style: Typo.body(13, height: 1.5, color: Signal.textMuted),
                  ),
                ]),
              ),
              const SizedBox(width: 16),
              Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                    color: widget.on ? Signal.signal : null,
                    borderRadius: Corners.small,
                    border: Border.all(color: widget.on ? Signal.signal : Signal.textMuted)),
                child: widget.on ? const Icon(Icons.check, size: 18, color: Signal.ink) : null,
              ),
            ]),
          ),
        ),
      );
}
