import 'dart:async';

import 'package:flutter/widgets.dart';

import '../../api/export.dart';
import 'reader_repository.dart';

/// Notes which sentences the learner had on screen and which words they looked up, and sends it in batches. Only
/// started when the learner agreed to it in Profile. Best effort: failures never disturb the reader.
class ReadingTracker with WidgetsBindingObserver {
  ReadingTracker({required this._repository, required this.articleId, required this._isReading, required this._isOriginal});

  final ReaderRepository _repository;
  final int articleId;
  final bool Function() _isReading; // false while a sheet or another screen covers the article
  final bool Function(int sentenceId) _isOriginal; // false while the easier version is shown

  /// A sentence counts as seen after it was completely on screen this many seconds in a row.
  static const secondsToSee = 2;
  static const _secondsBetweenSends = 15;

  final _keys = <int, GlobalKey>{};
  final _visibleFor = <int, int>{};
  final _done = <int>{}; // seen, sent or waiting
  final _seen = <int>{}; // waiting to be sent
  final _taps = <WordTap>{}; // waiting to be sent
  Timer? _timer;
  int _ticks = 0;

  /// Goes on the widget that shows the sentence.
  Key keyFor(int sentenceId) => _keys.putIfAbsent(sentenceId, GlobalKey.new);

  void start() {
    WidgetsBinding.instance.addObserver(this);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  void tapped(int sentenceId, String word) {
    _taps.add(WordTap(sentenceId: sentenceId, surfaceForm: word));
    _done.add(sentenceId); // the backend counts its sentence as seen
  }

  void _tick() {
    if (_isReading()) {
      for (final MapEntry(key: id, value: key) in _keys.entries) {
        if (_done.contains(id)) continue;
        final seconds = _isOriginal(id) && _onScreen(key.currentContext) ? (_visibleFor[id] ?? 0) + 1 : 0;
        _visibleFor[id] = seconds;
        if (seconds >= secondsToSee) {
          _done.add(id);
          _seen.add(id);
        }
      }
    }
    if (++_ticks % _secondsBetweenSends == 0) unawaited(send());
  }

  /// Completely visible, or filling the whole screen (a very long sentence in large text).
  static bool _onScreen(BuildContext? sentence) {
    if (sentence == null) return false;
    final box = sentence.findRenderObject();
    final list = Scrollable.maybeOf(sentence)?.context.findRenderObject();
    if (box is! RenderBox || list is! RenderBox || !box.hasSize || !box.attached) return false;
    final top = box.localToGlobal(Offset.zero, ancestor: list).dy;
    final bottom = top + box.size.height;
    return (top >= 0 && bottom <= list.size.height) || (top <= 0 && bottom >= list.size.height);
  }

  Future<void> send() async {
    if (_seen.isEmpty && _taps.isEmpty) return;
    final seen = _seen.toList();
    final taps = _taps.toList();
    _seen.clear();
    _taps.clear();
    try {
      await _repository.recordReading(articleId, ReadingRequest(seenSentenceIds: seen, taps: taps));
    } catch (_) {
      _seen.addAll(seen); // tried again with the next batch
      _taps.addAll(taps);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) unawaited(send());
  }

  void dispose() {
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    unawaited(send());
  }
}
