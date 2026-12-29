import 'dart:async';

import 'package:linguist/features/auth/auth_repository.dart';
import 'package:linguist/features/feed/feed_article.dart';
import 'package:linguist/features/feed/feed_repository.dart';
import 'package:linguist/features/onboarding/profile.dart';
import 'package:linguist/features/onboarding/profile_repository.dart';

class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository({this.signedIn = true});

  bool signedIn;
  final _changes = StreamController<bool>.broadcast();

  @override
  bool get isSignedIn => signedIn;

  @override
  String? get accessToken => signedIn ? 'token' : null;

  @override
  Stream<bool> get signedInChanges => _changes.stream;

  /// Thrown by the next signIn, e.g. a Supabase network failure.
  Object? signInError;

  @override
  Future<void> signIn(String email, String password) async {
    final error = signInError;
    if (error != null) {
      signInError = null;
      throw error;
    }
    signedIn = true;
    _changes.add(true);
  }

  @override
  Future<bool> signUp(String email, String password) async {
    await signIn(email, password);
    return true;
  }

  int googleSignIns = 0;

  @override
  Future<void> signInWithGoogle() async => googleSignIns++;

  @override
  Future<void> signOut() async {
    signedIn = false;
    _changes.add(false);
  }
}

const testOptions = OnboardingOptions(
  explanationLanguages: ['en', 'te'],
  targetLanguages: ['fr', 'de', 'hi'],
  cefrLevels: ['A1', 'A2', 'B1', 'B2', 'C1', 'C2'],
  interestSuggestions: ['technology', 'science', 'business', 'sports', 'culture', 'health', 'politics', 'travel'],
);

class FakeProfileRepository implements ProfileRepository {
  FakeProfileRepository({this.stored, this.fetchError});

  /// Thrown by fetch while set.
  Object? fetchError;

  Profile? stored;
  Profile? lastSaved;

  @override
  Future<Profile?> fetch() async {
    final error = fetchError;
    if (error != null) throw error;
    return stored;
  }

  @override
  Future<OnboardingOptions> options() async => testOptions;

  Object? sharingError;

  @override
  Future<void> setTapSharing(bool enabled) async {
    final error = sharingError;
    if (error != null) throw error;
    final old = stored!;
    stored = Profile(
      explanationLanguage: old.explanationLanguage,
      targetLanguage: old.targetLanguage,
      cefrLevel: old.cefrLevel,
      interests: old.interests,
      dailyGoalMinutes: old.dailyGoalMinutes,
      shareTaps: enabled,
    );
  }

  Object? switchError;

  @override
  Future<void> switchLanguage(String language, String level) async {
    final error = switchError;
    if (error != null) throw error;
    final old = stored!;
    stored = Profile(
      explanationLanguage: old.explanationLanguage,
      targetLanguage: language,
      cefrLevel: level,
      interests: old.interests,
      dailyGoalMinutes: old.dailyGoalMinutes,
      otherLevels: {...old.levels}..remove(language),
    );
  }

  @override
  Future<Profile> save(Profile profile) async {
    lastSaved = profile;
    stored = profile;
    return profile;
  }
}

FeedArticle testArticle(int id, {String cefr = 'B1'}) => FeedArticle(
      id: id,
      title: 'Article $id',
      source: 'Tagesschau',
      cefrEstimate: cefr,
      readingMinutes: 3,
      teaser: 'First sentence of article $id.',
      topic: 'politics',
      knownPercent: 94,
      newWordCount: 6,
    );

/// Serves [total] articles in pages; [failPages] answer with an error once.
class FakeFeedRepository implements FeedRepository {
  FakeFeedRepository({this.total = 0, Set<int>? failPages}) : failPages = failPages ?? {};

  /// When set, every request fails with it (e.g. offline).
  Object? alwaysFail;

  int total;
  final Set<int> failPages;
  final opened = <int>{}; // left out, like the backend does
  final requests = <String>[];

  @override
  Future<FeedPageResult> page({required String language, required int page, int limit = feedPageSize}) async {
    requests.add('$language:$page');
    final always = alwaysFail;
    if (always != null) throw always;
    if (failPages.remove(page)) throw Exception('network down');
    final start = page * limit;
    final unread = [for (var id = 1; id <= total; id++) if (!opened.contains(id)) id];
    final ids = unread.skip(start).take(limit);
    return FeedPageResult(articles: ids.map(testArticle).toList(), hasMore: start + limit < unread.length);
  }
}
