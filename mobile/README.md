# Linguist mobile

Flutter (Material 3, one seed colour in `main.dart`), Riverpod, go_router, dio, supabase_flutter.

## Config

Settings live in `env.json` (copy `env.example.json`), passed at build time:

| Key | Purpose |
|---|---|
| `SUPABASE_URL`, `SUPABASE_PUBLISHABLE_KEY` | Supabase project (email + Google sign-in) |
| `API_BASE_URL` | Spring backend, endpoints under `/api` (Android emulator: `http://10.0.2.2:8080`) |
| `AUTH_REDIRECT_URL` | Deep link Google sign-in returns to (default `io.linguist.app://login-callback`) |

Google sign-in uses Supabase OAuth in the browser. One-time setup in the Supabase dashboard:
enable the Google provider (Authentication → Providers) and add `io.linguist.app://login-callback`
to Authentication → URL Configuration → Redirect URLs. The scheme is registered in
`android/app/src/main/AndroidManifest.xml` and `ios/Runner/Info.plist`.

Every dio request gets `Authorization: Bearer <Supabase access token>` from `core/auth_interceptor.dart`.

## Run

```bash
flutter run --dart-define-from-file=env.json
```

## API models

`lib/api/models` holds freezed + json_serializable models generated from the backend's OpenAPI schema
(springdoc `/v3/api-docs`), saved in `openapi/linguist.json`. Requests go through dio in the repositories,
so only the models are kept. After a backend API change:

```bash
tool/generate_api.sh --fetch   # backend running; without --fetch it regenerates from the saved schema
```

The backend's response schemas mark no fields as required, so generated fields are nullable; the
repositories map them to the app's own classes (`Profile`, `FeedArticle`).

## App flow

- Signed out → sign in (email/password or Google).
- Profile incomplete (no profile or no target language) → onboarding: explanation language → target
  language + level ("Not sure" = A1) → 3+ interests → daily goal. The router only shows these screens while
  the profile is incomplete.
- Otherwise → bottom navigation: Home (feed: pull to refresh, infinite scroll), Vocabulary, Progress
  (placeholders), Profile (summary, sign out).

## Test

```bash
flutter analyze && flutter test
```
