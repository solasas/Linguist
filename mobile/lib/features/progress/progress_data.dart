import '../../api/export.dart';

class DayStat {
  const DayStat(this.date, this.count);

  final DateTime date;
  final int count;
}

/// One of the last 7 days: minutes learned and whether anything was done.
class WeekDay {
  const WeekDay(this.date, this.minutes, this.active);

  final DateTime date;
  final int minutes;
  final bool active;
}

class WeakAreaStat {
  const WeakAreaStat(this.category, this.count);

  final String category; // API enum name, e.g. CONJUGATION
  final int count;
}

/// GET /api/progress for one language. Built from the generated [ProgressView].
class Progress {
  const Progress({
    required this.streakDays,
    required this.activeToday,
    required this.todayMinutes,
    required this.wordsSaved,
    required this.wordsMastered,
    required this.wordsDue,
    required this.lessonsCompleted,
    required this.weakAreas,
    required this.articlesPerDay,
    this.week = const [],
    this.cefrLevel,
    this.dailyGoalMinutes,
    this.averageLessonScore,
  });

  final String? cefrLevel; // self-reported
  final int streakDays;
  final bool activeToday;
  final int todayMinutes;
  final int? dailyGoalMinutes;
  final int wordsSaved;
  final int wordsMastered;
  final int wordsDue;
  final int lessonsCompleted; // last 7 days
  final double? averageLessonScore; // 0–1, last 7 days
  final List<WeakAreaStat> weakAreas;
  final List<DayStat> articlesPerDay;
  final List<WeekDay> week; // oldest first, today last

  int get weekMinutes => week.fold(0, (n, d) => n + d.minutes);

  factory Progress.fromApi(ProgressView v) => Progress(
        cefrLevel: v.cefrLevel,
        streakDays: v.streakDays ?? 0,
        activeToday: v.activeToday ?? false,
        todayMinutes: v.todayMinutes ?? 0,
        dailyGoalMinutes: v.dailyGoalMinutes,
        wordsSaved: v.wordsSaved ?? 0,
        wordsMastered: v.wordsMastered ?? 0,
        wordsDue: v.wordsDue ?? 0,
        lessonsCompleted: v.lessonsCompleted ?? 0,
        averageLessonScore: v.averageLessonScore,
        weakAreas: [
          for (final w in v.weakAreas ?? const <WeakArea>[])
            if (w.category != null) WeakAreaStat(w.category!, w.count ?? 0),
        ],
        articlesPerDay: [
          for (final d in v.articlesPerDay ?? const <DayCount>[])
            if (d.date != null) DayStat(d.date!, d.count ?? 0),
        ],
        week: [
          for (final d in v.week ?? const <DayMinutes>[])
            if (d.date != null) WeekDay(d.date!, d.minutes ?? 0, d.active ?? false),
        ],
      );
}
