import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/core/api_client.dart';
import 'package:linguist/features/onboarding/profile.dart';
import 'package:linguist/features/onboarding/profile_repository.dart';

/// Answers requests like the backend's /api/me endpoints, keeping state in memory.
class FakeBackend implements HttpClientAdapter {
  Map<String, dynamic>? profile;
  final languages = <Map<String, dynamic>>[];
  final calls = <String>[];

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    final call = '${options.method} ${options.path}';
    calls.add(call);
    final body = options.data as Map<String, dynamic>?;
    switch (call) {
      case 'GET /api/me':
        return _json(200, {'user': {'id': 'u1', 'email': 'a@example.com'}, 'profile': profile, 'languages': languages});
      case 'PUT /api/me/profile':
        profile = {...body!, 'interfaceLanguage': body['explanationLanguage'], 'personalized': true};
        return _json(200, profile);
      case 'POST /api/me/languages':
        final language = {'id': languages.length + 1, ...body!};
        languages.add(language);
        return _json(201, language);
      case 'GET /api/me/options':
        return _json(200, {
          'explanationLanguages': ['en', 'te'], 'interfaceLanguages': ['en', 'te'], 'targetLanguages': ['fr', 'de'],
          'cefrLevels': ['A1', 'A2', 'B1', 'B2', 'C1', 'C2'], 'interestSuggestions': ['sport'],
          'minDailyGoalMinutes': 5, 'maxDailyGoalMinutes': 120,
        });
    }
    if (options.method == 'POST' && options.path.endsWith('/select')) {
      final id = int.parse(options.path.split('/')[4]);
      final language = languages.firstWhere((l) => l['id'] == id);
      languages..remove(language)..insert(0, language);
      return _json(200, language);
    }
    if (options.method == 'PATCH' && options.path.startsWith('/api/me/languages/')) {
      final id = int.parse(options.path.split('/').last);
      final language = languages.firstWhere((l) => l['id'] == id);
      language['cefrLevel'] = body!['cefrLevel'];
      return _json(200, language);
    }
    return _json(404, {'title': 'Resource not found', 'status': 404, 'detail': 'No route $call'});
  }

  static ResponseBody _json(int status, Object? data) => ResponseBody.fromString(jsonEncode(data), status,
      headers: {Headers.contentTypeHeader: [Headers.jsonContentType]});

  @override
  void close({bool force = false}) {}
}

const answers = Profile(
  explanationLanguage: 'en',
  targetLanguage: 'de',
  cefrLevel: 'A2',
  interests: ['sport'],
  dailyGoalMinutes: 15,
);

void main() {
  late FakeBackend backend;
  late ApiProfileRepository repository;

  setUp(() {
    backend = FakeBackend();
    repository = ApiProfileRepository(Dio()..httpClientAdapter = backend);
  });

  test('fetch is null until both a profile and a target language exist', () async {
    expect(await repository.fetch(), isNull);
    backend.profile = {'explanationLanguage': 'en', 'interests': ['sport'], 'dailyGoalMinutes': 15};
    expect(await repository.fetch(), isNull);
  });

  test('save stores the profile, then adds the target language', () async {
    final saved = await repository.save(answers);

    expect(backend.calls, ['PUT /api/me/profile', 'GET /api/me', 'POST /api/me/languages', 'GET /api/me']);
    expect(saved.targetLanguage, 'de');
    expect(saved.cefrLevel, 'A2');
    expect(saved.personalized, isTrue);
    expect((await repository.fetch())!.interests, ['sport']);
  });

  test('saving again with a new level patches the existing language', () async {
    await repository.save(answers);
    backend.calls.clear();

    final saved = await repository.save(const Profile(
        explanationLanguage: 'en', targetLanguage: 'de', cefrLevel: 'B1', interests: ['sport'], dailyGoalMinutes: 15));

    expect(backend.calls, contains('PATCH /api/me/languages/1'));
    expect(backend.calls, isNot(contains('POST /api/me/languages')));
    expect(saved.cefrLevel, 'B1');
    expect(backend.languages, hasLength(1));
  });

  test('switching adds a new language, reuses a known one and keeps the levels', () async {
    await repository.save(answers); // de, A2
    await repository.switchLanguage('hi', 'A1');
    var profile = (await repository.fetch())!;
    expect((profile.targetLanguage, profile.cefrLevel), ('hi', 'A1'));
    expect(profile.levels, {'hi': 'A1', 'de': 'A2'});

    backend.calls.clear();
    await repository.switchLanguage('de', 'A2');
    expect(backend.calls, ['GET /api/me', 'POST /api/me/languages/1/select']);
    profile = (await repository.fetch())!;
    expect((profile.targetLanguage, profile.levels.length), ('de', 2));
  });

  test('options come from /api/me/options', () async {
    final options = await repository.options();
    expect(options.targetLanguages, ['fr', 'de']);
    expect(options.explanationLanguages, ['en', 'te']);
  });

  test('backend errors become ApiException', () async {
    final missing = ApiProfileRepository(Dio()..httpClientAdapter = _NotFound());
    await expectLater(missing.fetch(), throwsA(isA<ApiException>().having((e) => e.status, 'status', 404)));
  });
}

class _NotFound extends FakeBackend {
  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async =>
      FakeBackend._json(404, {'title': 'Resource not found', 'status': 404});
}
