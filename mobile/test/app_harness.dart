import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:linguist/features/auth/auth_repository.dart';
import 'package:linguist/features/feed/feed_repository.dart';
import 'package:linguist/features/onboarding/profile.dart';
import 'package:linguist/features/onboarding/profile_repository.dart';
import 'package:linguist/features/reader/reader_repository.dart';
import 'package:linguist/features/reader/speech.dart';
import 'package:linguist/features/vocabulary/vocabulary_repository.dart';
import 'package:linguist/features/lesson/lesson_repository.dart';
import 'package:linguist/features/tutor/tutor_repository.dart';
import 'package:linguist/core/session_tracker.dart';
import 'package:linguist/features/progress/progress_repository.dart';
import 'package:linguist/features/feedback/feedback_repository.dart';
import 'package:linguist/main.dart';

import 'fakes.dart';
import 'reader_fakes.dart';
import 'lesson_fakes.dart';
import 'feedback_fakes.dart';
import 'progress_fakes.dart';
import 'tutor_fakes.dart';
import 'vocabulary_fakes.dart';

const learner = Profile(
  explanationLanguage: 'en',
  targetLanguage: 'de',
  cefrLevel: 'B1',
  interests: ['technology', 'science', 'travel'],
  dailyGoalMinutes: 10,
);

/// The whole app with fake auth, profile and feed backends.
Widget app({
  FakeAuthRepository? auth,
  FakeProfileRepository? profiles,
  FakeFeedRepository? feed,
  FakeReaderRepository? reader,
  FakeSpeech? speech,
  FakeVocabularyRepository? vocabulary,
  FakeLessonRepository? lessons,
  FakeTutorRepository? tutor,
  FakeProgressRepository? progress,
  FakeSessionsRepository? sessions,
  FakeFeedbackRepository? feedback,
}) =>
    ProviderScope(
      overrides: [
        authRepositoryProvider.overrideWithValue(auth ?? FakeAuthRepository()),
        profileRepositoryProvider.overrideWithValue(profiles ?? FakeProfileRepository()),
        feedRepositoryProvider.overrideWithValue(feed ?? FakeFeedRepository()),
        readerRepositoryProvider.overrideWithValue(reader ?? FakeReaderRepository()),
        speechProvider.overrideWithValue(speech ?? FakeSpeech()),
        vocabularyRepositoryProvider.overrideWithValue(vocabulary ?? FakeVocabularyRepository(words: [])),
        lessonRepositoryProvider.overrideWithValue(lessons ?? FakeLessonRepository()),
        tutorRepositoryProvider.overrideWithValue(tutor ?? FakeTutorRepository()),
        progressRepositoryProvider.overrideWithValue(progress ?? FakeProgressRepository()),
        sessionsRepositoryProvider.overrideWithValue(sessions ?? FakeSessionsRepository()),
        feedbackRepositoryProvider.overrideWithValue(feedback ?? FakeFeedbackRepository()),
      ],
      child: const LinguistApp(),
    );
