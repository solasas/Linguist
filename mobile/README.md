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

## Release (Android)

Production settings come from `env.prod.json` (git-ignored; copy `env.prod.example.json` and fill in the hosted
Supabase project and the deployed API's https URL).

1. **Upload key (once, keep it safe: losing it means you can't update the app):**
   ```bash
   keytool -genkeypair -v -keystore ~/linguist-upload.jks -storetype JKS -keyalg RSA -keysize 2048 \
     -validity 10000 -alias upload
   ```
   Then create `android/key.properties` (git-ignored) with your own passwords:
   ```properties
   storePassword=<the keystore password you chose>
   keyPassword=<the key password you chose>
   keyAlias=upload
   storeFile=/Users/<you>/linguist-upload.jks
   ```
   Without `key.properties` release builds are signed with the debug key (Gradle warns); fine for a smoke test only.
2. **Icon:** drawn by `python3 tool/make_icons.py` (needs Pillow), which writes `assets/icon.png` and every Android and
   iOS size. The script names the two other files that draw the same logo.
3. **Build the signed APK** (the version comes from `pubspec.yaml`, `version: 1.0.0+1`):
   ```bash
   cd mobile
   cp env.prod.example.json env.prod.json   # edit: SUPABASE_URL, SUPABASE_PUBLISHABLE_KEY, API_BASE_URL, APP_VERSION
   flutter build apk --release --dart-define-from-file=env.prod.json
   ```
   Output: `build/app/outputs/flutter-apk/app-release.apk`. Check the signature and install on a phone:
   ```bash
   $ANDROID_HOME/build-tools/36.0.0/apksigner verify --print-certs build/app/outputs/flutter-apk/app-release.apk
   adb install -r build/app/outputs/flutter-apk/app-release.apk
   ```
   For Google Play use `flutter build appbundle --release --dart-define-from-file=env.prod.json` instead.

The app name is "Linguist" (Android label, iOS display name). Release builds need `INTERNET` in the main manifest
(added). `API_BASE_URL` must be https in production.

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
- Otherwise → bottom navigation: Home (feed: pull to refresh, infinite scroll), Vocabulary, Progress, Profile
  (summary, sign out). The CEFR level is shown as "self-reported": nothing measures it yet.
- Progress: streak header (streak, today's minutes vs the daily goal, level), stat tiles, a bar chart of articles
  read per day (fl_chart, last 14 days) and "Weak areas"; tapping one opens a tutor chat focused on it
  (`/chat?focus=CONJUGATION`). Reloaded whenever the tab is opened; pull to refresh.
- Learning sessions: the reader, lesson, review and chat screens are wrapped in `SessionScope`, which calls
  `POST /api/sessions/start` when the screen opens and `/end` when it closes or the app goes to the background.
- Tutor chat (`/chat`, `/chat?article=ID`): from Home ("Chat with tutor") or the reader ("Discuss this article").
  Learner messages show the tutor's corrections underneath with the corrected words highlighted; tutor messages
  have a play button (flutter_tts, the conversation's language). A failed message can be retried.
- Vocabulary: "Review now (N due)" and a searchable list of saved words. Review (`/review`): flashcards with the
  word and its source sentence (word highlighted); tap to flip to the meaning and example; Again / Hard / Good /
  Easy send SM-2 grades 1 / 3 / 4 / 5; a summary at the end.
- Tapping a feed card opens the reader (`/articles/:id`): tap a word for its meaning and "Save word", long-press a
  sentence for an explanation, Summary, translation mode (translations come from explain-sentence, loaded as
  sentences scroll into view), text size, read-aloud with flutter_tts in the article's language (0.75x / 1x),
  and "Start lesson" (generates the lesson; `/lessons/:id` is a placeholder for now). Explanations stay in
  memory for the session, so re-taps are instant; failures show Retry (Riverpod's auto-retry is off there).

## Errors

Every error shown to the learner goes through `core/errors.dart` (`friendlyMessage`): the backend's ProblemDetail
text, "You're offline…" for connection failures (with a wifi-off icon), a timeout or server message, or the screen's
own fallback. Raw exception text never reaches the screen. Pull-to-refresh failures keep the loaded content and
show a snack bar. Uncaught errors are logged and, in release builds, a broken widget shows a short message instead
of an error screen (`installErrorHandlers` in `main.dart`).

## Test

```bash
flutter analyze && flutter test
```
