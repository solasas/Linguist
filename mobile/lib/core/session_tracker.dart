import 'package:dio/dio.dart' show Dio;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../api/export.dart';
import 'api_client.dart';

/// What the learner is doing; sent to POST /api/sessions/start.
enum SessionKind { reading, lesson, review, chat }

abstract class SessionsRepository {
  /// Returns the session id.
  Future<int> start(SessionKind kind);
  Future<void> end(int id);
}

class ApiSessionsRepository implements SessionsRepository {
  ApiSessionsRepository(this._dio);

  final Dio _dio;

  @override
  Future<int> start(SessionKind kind) => apiCall(() async {
        final response = await _dio.post<Map<String, dynamic>>('/api/sessions/start',
            data: StartSessionRequest(kind: StartSessionRequestKind.fromJson(kind.name.toUpperCase())).toJson());
        return SessionView.fromJson(response.data!).id!;
      });

  @override
  Future<void> end(int id) => apiCall(() async {
        await _dio.post<Map<String, dynamic>>('/api/sessions/$id/end');
      });
}

final sessionsRepositoryProvider =
    Provider<SessionsRepository>((ref) => ApiSessionsRepository(ref.watch(dioProvider)));

/// Records a learning session while [child] is on screen: starts when shown, ends when closed, and is
/// paused while the app is in the background. Tracking is best effort: failures never disturb the screen.
class SessionScope extends ConsumerStatefulWidget {
  const SessionScope({super.key, required this.kind, required this.child});

  final SessionKind kind;
  final Widget child;

  @override
  ConsumerState<SessionScope> createState() => _SessionScopeState();
}

class _SessionScopeState extends ConsumerState<SessionScope> with WidgetsBindingObserver {
  late final SessionsRepository _repo = ref.read(sessionsRepositoryProvider);
  Future<int?>? _session;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _start();
  }

  void _start() {
    _session ??= _repo.start(widget.kind).then<int?>((id) => id, onError: (_) => null);
  }

  void _end() {
    final session = _session;
    _session = null;
    session?.then((id) {
      if (id != null) _repo.end(id).catchError((_) {});
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _start();
    } else if (state == AppLifecycleState.paused || state == AppLifecycleState.detached) {
      _end();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _end();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
