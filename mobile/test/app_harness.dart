import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:linguist/features/auth/auth_repository.dart';
import 'package:linguist/features/feed/feed_repository.dart';
import 'package:linguist/features/onboarding/profile.dart';
import 'package:linguist/features/onboarding/profile_repository.dart';
import 'package:linguist/main.dart';

import 'fakes.dart';

const learner = Profile(
  explanationLanguage: 'en',
  targetLanguage: 'de',
  cefrLevel: 'B1',
  interests: ['technology', 'science', 'travel'],
  dailyGoalMinutes: 10,
);

/// The whole app with fake auth, profile and feed backends.
Widget app({FakeAuthRepository? auth, FakeProfileRepository? profiles, FakeFeedRepository? feed}) => ProviderScope(
      overrides: [
        authRepositoryProvider.overrideWithValue(auth ?? FakeAuthRepository()),
        profileRepositoryProvider.overrideWithValue(profiles ?? FakeProfileRepository()),
        feedRepositoryProvider.overrideWithValue(feed ?? FakeFeedRepository()),
      ],
      child: const LinguistApp(),
    );
