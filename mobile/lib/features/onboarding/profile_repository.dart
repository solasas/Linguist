import 'package:dio/dio.dart' show Dio;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../api/export.dart';
import '../../core/api_client.dart';
import 'profile.dart';

abstract class ProfileRepository {
  /// Returns null when the learner has not finished onboarding.
  Future<Profile?> fetch();
  Future<Profile> save(Profile profile);
  Future<OnboardingOptions> options();
}

/// Backend /api/me endpoints, parsed with the generated API models.
class ApiProfileRepository implements ProfileRepository {
  ApiProfileRepository(this._dio);

  final Dio _dio;

  Future<MeResponse> _me() async => MeResponse.fromJson((await _dio.get<Map<String, dynamic>>('/api/me')).data!);

  @override
  Future<Profile?> fetch() => apiCall(() async => Profile.fromMe(await _me()));

  /// Saves the profile, then adds the target language or changes its level if the learner already has it.
  @override
  Future<Profile> save(Profile profile) => apiCall(() async {
        await _dio.put<Map<String, dynamic>>('/api/me/profile', data: profile.toRequest().toJson());
        final existing = (await _me()).languages?.where((l) => l.targetLanguage == profile.targetLanguage).firstOrNull;
        if (existing == null) {
          await _dio.post<Map<String, dynamic>>('/api/me/languages',
              data: AddLanguageRequest(
                targetLanguage: profile.targetLanguage,
                cefrLevel: AddLanguageRequestCefrLevel.fromJson(profile.cefrLevel),
              ).toJson());
        } else if (existing.cefrLevel?.json != profile.cefrLevel) {
          await _dio.patch<Map<String, dynamic>>('/api/me/languages/${existing.id}',
              data: UpdateLanguageRequest(cefrLevel: UpdateLanguageRequestCefrLevel.fromJson(profile.cefrLevel))
                  .toJson());
        }
        return Profile.fromMe(await _me())!;
      });

  @override
  Future<OnboardingOptions> options() => apiCall(() async => OnboardingOptions.fromApi(
      Options.fromJson((await _dio.get<Map<String, dynamic>>('/api/me/options')).data!)));
}

final profileRepositoryProvider =
    Provider<ProfileRepository>((ref) => ApiProfileRepository(ref.watch(dioProvider)));

/// The signed-in learner's profile; null means onboarding is still needed.
final profileProvider = FutureProvider<Profile?>((ref) => ref.watch(profileRepositoryProvider).fetch());

final onboardingOptionsProvider =
    FutureProvider<OnboardingOptions>((ref) => ref.watch(profileRepositoryProvider).options());
