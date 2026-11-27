import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../app_harness.dart';
import '../../fakes.dart';
import 'package:linguist/features/progress/progress_data.dart';

import '../../progress_fakes.dart';
import '../../tutor_fakes.dart';

void main() {
  late FakeProgressRepository progress;
  late FakeTutorRepository tutor;

  final list = find.descendant(of: find.byKey(const Key('progress-list')), matching: find.byType(Scrollable)).first;

  Future<void> openProgress(WidgetTester tester, {FakeProgressRepository? repo}) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.7;
    addTearDown(tester.view.reset);
    progress = repo ?? FakeProgressRepository();
    tutor = FakeTutorRepository();
    await tester.pumpWidget(app(profiles: FakeProfileRepository(stored: learner), progress: progress, tutor: tutor));
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(of: find.byType(NavigationBar), matching: find.text('Progress')));
    await tester.pumpAndSettle();
  }

  testWidgets('streak header shows the streak, minutes against the goal and the self-reported level', (tester) async {
    await openProgress(tester);
    expect(find.text('4-day streak'), findsOneWidget);
    expect(find.text('You learned today.'), findsOneWidget);
    expect(find.text('Today: 6 of 10 min'), findsOneWidget);
    expect(find.text('German level: B1 (self-reported)'), findsOneWidget);
    expect(progress.loads.last.$1, 'de');
    expect(progress.loads.last.$2, DateTime.now().timeZoneOffset.inMinutes);
  });

  testWidgets('stat tiles, a 14-day bar chart and weak areas', (tester) async {
    await openProgress(tester);
    expect(find.descendant(of: find.byKey(const Key('tile-saved')), matching: find.text('12')), findsOneWidget);
    expect(find.descendant(of: find.byKey(const Key('tile-mastered')), matching: find.text('3')), findsOneWidget);
    expect(find.descendant(of: find.byKey(const Key('tile-due')), matching: find.text('5')), findsOneWidget);
    expect(find.descendant(of: find.byKey(const Key('tile-lessons')), matching: find.text('2')), findsOneWidget);
    expect(find.descendant(of: find.byKey(const Key('tile-score')), matching: find.text('75%')), findsOneWidget);

    final chart = tester.widget<BarChart>(find.byKey(const Key('articles-chart')));
    expect(chart.data.barGroups, hasLength(14));
    expect(chart.data.barGroups.last.barRods.single.toY, 3);

    await tester.scrollUntilVisible(find.byKey(const Key('weak-GENDER')), 200,
        scrollable: list);
    expect(find.text('Verb conjugation'), findsOneWidget);
    expect(find.text('4 mistakes · practise with the tutor'), findsOneWidget);
    expect(find.text('Noun gender'), findsOneWidget);
  });

  testWidgets('tapping a weak area starts a tutor chat focused on it', (tester) async {
    await openProgress(tester);
    await tester.scrollUntilVisible(find.byKey(const Key('weak-CONJUGATION')), 200,
        scrollable: list);
    await tester.tap(find.byKey(const Key('weak-CONJUGATION')));
    await tester.pumpAndSettle();

    expect(tutor.focuses, ['CONJUGATION']);
    expect(tutor.starts, [null]);
    expect(find.text('Practise: Verb conjugation'), findsOneWidget);
    expect(find.text('Was hast du gestern gemacht?'), findsOneWidget);
  });

  testWidgets('no averages and no weak areas yet; errors can be retried', (tester) async {
    final repo = FakeProgressRepository(progress: Progress(
      streakDays: 0, activeToday: false, todayMinutes: 0, dailyGoalMinutes: 15, wordsSaved: 0, wordsMastered: 0,
      wordsDue: 0, lessonsCompleted: 0, weakAreas: const [], articlesPerDay: const [],
    ))..failNext = true;
    await openProgress(tester, repo: repo);
    expect(find.text('Progress is unavailable'), findsOneWidget);
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(find.text('0-day streak'), findsOneWidget);
    expect(find.text('Learn today to keep it going.'), findsOneWidget);
    expect(find.descendant(of: find.byKey(const Key('tile-score')), matching: find.text('—')), findsOneWidget);
    await tester.scrollUntilVisible(find.textContaining('No mistakes recorded'), 200, scrollable: list);
    expect(find.textContaining('No mistakes recorded'), findsOneWidget);
  });

  testWidgets('opening the tab again reloads the figures', (tester) async {
    await openProgress(tester);
    final before = progress.loads.length;
    await tester.tap(find.descendant(of: find.byType(NavigationBar), matching: find.text('Home')));
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(of: find.byType(NavigationBar), matching: find.text('Progress')));
    await tester.pumpAndSettle();
    expect(progress.loads.length, greaterThan(before));
  });
}
