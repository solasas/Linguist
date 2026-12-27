import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/auth_repository.dart';
import '../features/auth/sign_in_screen.dart';
import '../features/feedback/feedback_screen.dart';
import '../features/home/home_screen.dart';
import '../features/lesson/lesson_screen.dart';
import '../features/onboarding/profile.dart';
import '../features/onboarding/profile_repository.dart';
import '../features/onboarding/steps/daily_goal_step.dart';
import '../features/onboarding/steps/explanation_language_step.dart';
import '../features/onboarding/steps/interests_step.dart';
import '../features/onboarding/steps/target_language_step.dart';
import '../features/profile/language_screen.dart';
import '../features/profile/profile_screen.dart';
import '../features/progress/progress_screen.dart';
import '../features/reader/reader_screen.dart';
import '../features/review/review_screen.dart';
import '../features/tutor/chat_screen.dart';
import '../features/vocabulary/vocabulary_screen.dart';
import 'app_shell.dart';
import 'router_refresh.dart';
import 'startup_screen.dart';

/// Where a location should go, given sign-in state and the profile (null = profile incomplete).
/// Returns null to stay. Pure function so it can be unit-tested.
String? redirectFor(String location, {required bool signedIn, required AsyncValue<Profile?> profile}) {
  if (!signedIn) return location == '/sign-in' ? null : '/sign-in';
  if (location == '/sign-in') return '/';
  // Wait on the startup screen until the profile is known (also after an error, which it shows).
  if (!profile.hasValue || (location == '/' && profile.isLoading)) return location == '/' ? null : '/';
  final inOnboarding = location.startsWith('/onboarding');
  if (profile.value == null) return inOnboarding ? null : '/onboarding';
  return inOnboarding || location == '/' ? '/home' : null;
}

final routerProvider = Provider<GoRouter>((ref) {
  final auth = ref.watch(authRepositoryProvider);
  final refresh = RouterRefresh(auth.signedInChanges, onAuthChange: () => ref.invalidate(profileProvider));
  ref.listen(profileProvider, (_, _) => refresh.refresh());
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: '/',
    refreshListenable: refresh,
    redirect: (context, state) =>
        redirectFor(state.matchedLocation, signedIn: auth.isSignedIn, profile: ref.read(profileProvider)),
    routes: [
      GoRoute(path: '/', builder: (_, _) => const StartupScreen()),
      GoRoute(path: '/sign-in', builder: (_, _) => const SignInScreen()),
      GoRoute(path: '/onboarding', builder: (_, _) => const ExplanationLanguageStep()),
      GoRoute(path: '/onboarding/target', builder: (_, _) => const TargetLanguageStep()),
      GoRoute(path: '/onboarding/interests', builder: (_, _) => const InterestsStep()),
      GoRoute(path: '/onboarding/goal', builder: (_, _) => const DailyGoalStep()),
      GoRoute(
        path: '/articles/:id',
        builder: (_, state) => ReaderScreen(articleId: int.parse(state.pathParameters['id']!)),
      ),
      GoRoute(
        path: '/chat',
        builder: (_, state) => ChatScreen(
          articleId: int.tryParse(state.uri.queryParameters['article'] ?? ''),
          focus: state.uri.queryParameters['focus'],
        ),
      ),
      GoRoute(
        path: '/feedback',
        builder: (_, state) => FeedbackScreen(screen: state.uri.queryParameters['from']),
      ),
      GoRoute(path: '/review', builder: (_, _) => const ReviewScreen()),
      GoRoute(path: '/profile', builder: (_, _) => const ProfileScreen()),
      GoRoute(path: '/profile/language', builder: (_, _) => const LanguageScreen()),
      GoRoute(
        path: '/articles/:id/lesson',
        builder: (_, state) => LessonScreen(articleId: int.parse(state.pathParameters['id']!)),
      ),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => AppShell(shell: shell),
        branches: [
          StatefulShellBranch(routes: [GoRoute(path: '/home', builder: (_, _) => const HomeScreen())]),
          StatefulShellBranch(routes: [GoRoute(path: '/vocabulary', builder: (_, _) => const VocabularyScreen())]),
          StatefulShellBranch(routes: [GoRoute(path: '/tutor', builder: (_, _) => const ChatScreen())]),
          StatefulShellBranch(routes: [GoRoute(path: '/progress', builder: (_, _) => const ProgressScreen())]),
        ],
      ),
    ],
  );
});
