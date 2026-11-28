import 'package:linguist/core/api_client.dart';
import 'package:linguist/core/session_tracker.dart';
import 'package:linguist/features/progress/progress_data.dart';
import 'package:linguist/features/progress/progress_repository.dart';

final testProgress = Progress(
  cefrLevel: 'B1',
  streakDays: 4,
  activeToday: true,
  todayMinutes: 6,
  dailyGoalMinutes: 10,
  wordsSaved: 12,
  wordsMastered: 3,
  wordsDue: 5,
  lessonsCompleted: 2,
  averageLessonScore: 0.75,
  weakAreas: const [WeakAreaStat('CONJUGATION', 4), WeakAreaStat('GENDER', 2)],
  articlesPerDay: [
    for (var i = 13; i >= 0; i--) DayStat(DateTime(2026, 11, 27).subtract(Duration(days: i)), i == 0 ? 3 : i % 3),
  ],
  week: [
    for (var i = 6; i >= 0; i--) WeekDay(DateTime(2026, 11, 27).subtract(Duration(days: i)), i == 5 ? 0 : 10 - i, i != 5),
  ],
);

class FakeProgressRepository implements ProgressRepository {
  FakeProgressRepository({Progress? progress}) : progress = progress ?? testProgress;

  Progress progress;
  final loads = <(String, int)>[];
  int failures = 0; // the next this many loads fail

  @override
  Future<Progress> load({required String language, required int tzOffsetMinutes}) async {
    loads.add((language, tzOffsetMinutes));
    if (failures > 0) {
      failures--;
      throw ApiException(status: 500, title: 'Error', detail: 'Progress is unavailable');
    }
    return progress;
  }
}

/// Records started and ended sessions in order.
class FakeSessionsRepository implements SessionsRepository {
  final events = <String>[];
  int _id = 0;

  @override
  Future<int> start(SessionKind kind) async {
    final id = ++_id;
    events.add('start ${kind.name} $id');
    return id;
  }

  @override
  Future<void> end(int id) async => events.add('end $id');
}
