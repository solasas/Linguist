import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/app/router.dart';
import 'package:linguist/features/onboarding/profile.dart';

import '../app_harness.dart';

void main() {
  const none = AsyncData<Profile?>(null);
  const complete = AsyncData<Profile?>(learner);
  const loading = AsyncLoading<Profile?>();

  test('signed-out users always go to sign-in', () {
    expect(redirectFor('/home', signedIn: false, profile: complete), '/sign-in');
    expect(redirectFor('/onboarding', signedIn: false, profile: none), '/sign-in');
    expect(redirectFor('/sign-in', signedIn: false, profile: none), isNull);
  });

  test('after sign-in the startup screen waits for the profile', () {
    expect(redirectFor('/sign-in', signedIn: true, profile: loading), '/');
    expect(redirectFor('/', signedIn: true, profile: loading), isNull);
    expect(redirectFor('/home', signedIn: true, profile: loading), '/');
    expect(redirectFor('/', signedIn: true, profile: AsyncError<Profile?>('x', StackTrace.empty)), isNull);
  });

  test('onboarding is shown only while the profile is incomplete', () {
    expect(redirectFor('/', signedIn: true, profile: none), '/onboarding');
    expect(redirectFor('/home', signedIn: true, profile: none), '/onboarding');
    expect(redirectFor('/onboarding/interests', signedIn: true, profile: none), isNull);

    expect(redirectFor('/', signedIn: true, profile: complete), '/home');
    expect(redirectFor('/onboarding', signedIn: true, profile: complete), '/home');
    expect(redirectFor('/onboarding/goal', signedIn: true, profile: complete), '/home');
    expect(redirectFor('/profile', signedIn: true, profile: complete), isNull);
  });

  test('a profile refresh does not bounce the learner off the current tab', () async {
    final provider = FutureProvider<Profile?>((ref) async => learner);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    await container.read(provider.future);
    container.invalidate(provider);
    final refreshing = container.read(provider);
    expect(refreshing.isLoading && refreshing.hasValue, isTrue);
    expect(redirectFor('/vocabulary', signedIn: true, profile: refreshing), isNull);
    expect(redirectFor('/', signedIn: true, profile: refreshing), isNull); // startup waits for fresh data
  });
}
