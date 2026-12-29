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

  /// Makes [language] the one to learn now, at [level]; adds it if it is new to the learner.
  Future<void> switchLanguage(String language, String level);

  /// Whether the words the learner looks up are recorded. Off also deletes what was recorded.
  Future<void> setTapSharing(bool enabled);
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
        await _setLevel(profile.targetLanguage, profile.cefrLevel);
        return Profile.fromMe(await _me())!;
      });

  @override
  Future<void> switchLanguage(String language, String level) => apiCall(() async {
        final id = await _setLevel(language, level);
        await _dio.post<Map<String, dynamic>>('/api/me/languages/$id/select');
      });

  @override
  Future<void> setTapSharing(bool enabled) => apiCall(() async => _dio
      .put<Map<String, dynamic>>('/api/me/tap-sharing', data: TapSharingRequest(enabled: enabled).toJson()));

  /// Adds the language, or changes its level if the learner already has it. Returns its id.
  Future<int> _setLevel(String language, String level) async {
    final existing = (await _me()).languages?.where((l) => l.targetLanguage == language).firstOrNull;
    if (existing == null) {
      final added = await _dio.post<Map<String, dynamic>>('/api/me/languages',
          data: AddLanguageRequest(targetLanguage: language, cefrLevel: AddLanguageRequestCefrLevel.fromJson(level))
              .toJson());
      return LanguageView.fromJson(added.data!).id!;
    }
    if (existing.cefrLevel?.json != level) {
      await _dio.patch<Map<String, dynamic>>('/api/me/languages/${existing.id}',
          data: UpdateLanguageRequest(cefrLevel: UpdateLanguageRequestCefrLevel.fromJson(level)).toJson());
    }
    return existing.id!;
  }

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

/// The language the learner studies now (BCP 47); null until the profile is loaded.
final currentLanguageProvider =
    FutureProvider<String?>((ref) async => (await ref.watch(profileProvider.future))?.targetLanguage);
