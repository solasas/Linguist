# Linguist backend

Spring Boot 4.0 (Java 21, Maven), base package `com.linguist`, packages by feature:
`config, auth, profile, content, ai, reader, lesson, vocab, tutor, progress`.

## Database schema

Flyway owns the **whole** schema, including the tables `/pipeline` writes to:
[`src/main/resources/db/migration`](src/main/resources/db/migration). `V1__init.sql` creates
users, learner profiles/languages, sources, content items and sentences, vocabulary
(items, occurrences, spaced-repetition progress), ingestion jobs and `vector_store`.
Hibernate runs with `ddl-auto=validate`, so every JPA entity is checked against the migrations at startup.

`vector_store` has exactly the layout Spring AI's `PgVectorStore` expects
(`id uuid, content text, metadata json, embedding vector(1024)`, HNSW cosine index), with
`spring.ai.vectorstore.pgvector.initialize-schema=false`. Never change a migration that has been applied
anywhere; add a new `V<n>__*.sql` instead.

## Configuration

Secrets are read from environment variables only.

| Variable | Required | Default | Purpose |
|---|---|---|---|
| `DB_PASSWORD` | yes | — | Database password (`linguist` for docker-compose) |
| `DB_URL` | no | `jdbc:postgresql://localhost:5433/linguist` | JDBC URL (Supabase: its pooler URL) |
| `DB_USER` | no | `linguist` | Database user |
| `NVIDIA_API_KEY` | yes | — | NVIDIA API key (chat + embeddings) |
| `NVIDIA_BASE_URL` | no | `https://integrate.api.nvidia.com/v1` | OpenAI-compatible endpoint |
| `NVIDIA_CHAT_MODEL` | no | `nvidia/nemotron-3.5-lightning-30b-a3b` | Chat model |
| `EMBEDDING_MODEL` | no | `nvidia/nemotron-3.5-embed-1b` | Embedding model for search queries — must be the pipeline's value (same variable in `pipeline/.env`) |
| `EMBEDDING_DIMENSIONS` | no | `1024` | Must equal `vector_store`'s `VECTOR(1024)`; changing it needs a migration + re-embedding |
| `SUPABASE_URL` | no | `http://127.0.0.1:54321` | Supabase project URL; JWTs are verified via its JWKS |

The model provider is chosen by the starter in `pom.xml` (`spring-ai-starter-model-openai`, pointed at
NVIDIA) and `application.properties` only. Embeddings use `nvidia/nemotron-3.5-embed-1b` (1024 dims) with
`input_type=query`; the pipeline uses the same model with `input_type=passage`.

## Run

```bash
docker compose up -d --wait db          # from the repo root
export DB_PASSWORD=linguist NVIDIA_API_KEY=nvapi-...
mvn spring-boot:run
```

- `GET /api/health` — public; `{"status","database","time"}`, 503 when the database is down
- `GET /swagger-ui/index.html` — API docs
- `/api/**` — needs `Authorization: Bearer <Supabase access token>`. The first request creates the `users` row
  (JWT `sub` = user id, `email` claim required).
- `GET /api/me` — user, profile (`null` before onboarding) and target languages
- `PUT /api/me/profile` — `{"explanationLanguage":"en","interfaceLanguage":"en","interests":["sport"],"dailyGoalMinutes":15}`
  (`interfaceLanguage` optional, defaults to the explanation language)
- `POST /api/me/languages` — `{"targetLanguage":"de","cefrLevel":"A2"}` → 201; 409 if already added
- `PATCH /api/me/languages/{id}` — `{"cefrLevel":"B1"}`; 404 if the language is not the caller's
- `GET /api/me/options` — supported languages, CEFR levels, interest suggestions
- `GET /api/feed?lang=de&limit=20&page=0` — READY articles the learner has not opened, ranked by `FeedRanker`
  (level fit + interest match + recency, weights in `linguist.feed.*`). Items: id, title, source, publishedAt,
  cefrEstimate, readingMinutes, teaser (first sentence); plus page, limit, hasMore. `limit` 1–50.
  Interest match compares the interest vector stored on the profile with the article's chunks in `vector_store`.
- `GET /api/articles/{id}` — title, source, date, CEFR estimate, sentences with ids (404 until the pipeline enriched it).
  Records the open in `article_views`, so the article leaves the learner's feed
- `POST /api/articles/{id}/explain-sentence` — `{"sentenceId":123}` → translation, explanation, key words, grammar note
- `POST /api/articles/{id}/word` — `{"surfaceForm":"Preise","sentenceId":123}` → lemma, part of speech, gender,
  meaning in context, example, CEFR level (400 if the word is not in that sentence)
- `POST /api/articles/{id}/easier` — `{"sentenceIds":[1,2]}` (up to 6 marked `tooHard`) → easier versions fitted to the
  words this learner knows; a sentence without a good one is left out. Plain code picks the sentences (`EasierReading`)
  and checks the rewrites (`SentenceSimplifier`, `NewWordFinder`); a second model call checks the meaning.
- `POST /api/vocabulary/known` — "I know this word": same body as saving a word; it no longer counts as new
- `GET /api/articles/{id}/summary` — summary in the explanation language + simplified version in the article's language
- Reader answers use the learner's explanation language and their level in the article's language (else the
  article's estimate). They are cached in `llm_cache`, so a repeated request never calls the model again; an
  invalid model answer is retried once, then returns 502. Prompts: `src/main/resources/prompts/*.st`
  (editing one gives fresh answers, since the template hash is part of the cache key).
- `POST /api/articles/{id}/lesson` — the learner's lesson for the article: 200 if it exists, 201 if generated now.
  5 vocabulary items, a grammar note, 5 multiple-choice questions, 2 fill-in-blanks (answers are not included).
  Every vocabulary sentence and the grammar example must occur in the article and correctIndex must be 0–3;
  otherwise the lesson is generated once more, then bad items are dropped (so a lesson can hold fewer items).
- `POST /api/vocabulary` — `{"sourceContentItemId":1,"sentenceId":12,"surfaceForm":"Preise","vocabularyItemId":null,"lemma":"Preis"}`
  → 201; saves the word for review (due now), with its source sentence and the cached WordMeaning the reader showed.
  Without `vocabularyItemId` it uses the pipeline's item for that word form in the article, else `lemma` in the
  article's language. 409 if already saved; 422 for words the pipeline skipped (stop words, names, numbers)
- `GET /api/vocabulary?status=DUE|ALL` — `{"words":[...],"dueCount":3}`; each word has lemma, part of speech,
  surface form, source sentence, the cached meaning (no model call), SM-2 state and `due`. DUE: most overdue first;
  ALL (default): newest first
- `POST /api/vocabulary/{id}/review` — `{"grade":4}` (0–5) → new ease, interval, repetitions, dueAt
  (`vocab/Sm2Scheduler`, plain Java SM-2)
- `POST /api/lessons/{id}/questions/{index}/check` — `{"chosenIndex":2}` → `{correct, correctIndex, explanation}`;
  instant feedback in plain Java, nothing stored (answers stay out of the lesson response)
- `POST /api/lessons/{id}/vocabulary/{index}` — saves that vocabulary card for review → 201 (the pipeline's item for
  the lemma, the article sentence the card quotes, and the card's meaning as `meaningText`). 409 / 422 as above
- `POST /api/lessons/{id}/attempt` — `{"answers":{"questions":[0,2,1,3,0],"fillInBlank":["Kunden","teurer"]}}`
  (`null` = unanswered). Graded in plain Java; returns the score (0–1) and per-item results with explanations.
- `POST /api/conversations` — `{"contentItemId":1}` (optional) → 201 `{id, articleTitle, targetLanguage, cefrLevel,
  messages}`. With an article the tutor opens with a simple question about it (from the article summary); without,
  the conversation is in the learner's first target language (400 before onboarding) and the learner speaks first
- `POST /api/conversations/{id}/messages` — `{"text":"Ich habe gefahren."}` → `{learner, tutor}`: the learner message
  with `corrections` (original, corrected, explanation, category) and the tutor's reply + `followUp`. Corrections
  are saved to `learner_mistakes`; the 5 most recent go into the next prompt (`prompts/tutor.st`)
- `GET /api/conversations/{id}/messages` — the full history, oldest first (404 for another learner's conversation)
- Tutor memory: Spring AI `MessageWindowChatMemory` (last 20 messages) on `JdbcChatMemoryRepository`, table
  `spring_ai_chat_memory` created by Flyway (V11, `initialize-schema=never`); `tutorChatClient` has the
  `MessageChatMemoryAdvisor` and every call passes the conversation id as `ChatMemory.CONVERSATION_ID`.
  The screen's history is stored separately in `conversation_messages`, so it is never cut to 20 messages
- `GET /api/progress?lang=de&tzOffsetMinutes=330` — all from SQL (`progress/ProgressRepository`), no model:
  `streakDays` (consecutive local days with any activity; a streak ending yesterday stays alive today),
  `todayMinutes` vs `dailyGoalMinutes` (learning sessions; an unended session counts for at most 60 minutes),
  `wordsSaved` / `wordsMastered` (interval ≥ 21 days) / `wordsDue`, `lessonsCompleted` and `averageLessonScore`
  (last 7 days), `weakAreas` (top 3 mistake categories, last 14 days), `articlesPerDay` (14 local days, zeros
  included), and `cefrLevel` with `cefrLevelSource: "SELF_REPORTED"` (not measured yet).
  `tzOffsetMinutes` is the app's UTC offset, so days follow the learner's calendar
- `POST /api/sessions/start` — `{"kind":"READING"|"LESSON"|"REVIEW"|"CHAT"}` → 201 `{id, kind, startedAt}`;
  `POST /api/sessions/{id}/end` ends it (again: no change)
- `POST /api/conversations` also takes `{"focusCategory":"CONJUGATION"}` (free conversations): the tutor opens with
  a practice question on that kind of mistake and keeps the focus in every turn
- `GET /api/admin/review-export?lang=de&explanationLanguage=en&count=10` (admins) — `review.csv` for a human reviewer:
  the newest READY articles, 3 sentence explanations (sentences at 1/4, 1/2, 3/4; from `llm_cache` when cached) and
  1 lesson each (generated, not stored; rendered with its answers). Columns:
  `id, operation, article, input, output, correct, notes`; the reviewer fills `correct` (yes/no, ja/nein, …) and
  `notes`. UTF-8 with BOM so spreadsheets show umlauts. Synchronous: 10 articles = up to 40 model calls (4 at a time),
  so the first export can take a few minutes; a failed item gets a `GENERATION FAILED` row
- `POST /api/admin/review-import` (admins, multipart part `file`, max 2 MB) — reads the reviewed CSV (`,` or `;`, as
  German spreadsheets save it) → `{rows, reviewed, unreviewed, errorRate, operations: [{operation, reviewed,
  incorrect, errorRate}], commonNotes: [{note, count}], invalidRows}`
- `POST /api/feedback` — `{"category":"BUG"|"IDEA"|"CONTENT"|"OTHER","message":"…","screen":"reader",
  "appVersion":"1.0.0+1","platform":"android"}` → 201; stored in `feedback` (read with SQL)
- **Limits** (429 ProblemDetail the app shows as is): 60 requests/minute per user (`RateLimitFilter`, Bucket4j, in
  memory per instance; `Retry-After`), and 200 model calls per user per UTC day (`ai.AiBudget`, table `ai_usage`,
  checked by `AiBudgetAdvisor` before every model call; cache hits are free). `RATE_LIMIT_PER_MINUTE`,
  `AI_CALLS_PER_DAY`
- **Cache**: explanations, word meanings, summaries, lessons and article chat openings go through `llm_cache`
  (lessons and openings are shared by learners with the same article, level and explanation language). Tutor
  replies and focus openings are personal and never cached. Micrometer: `linguist.ai.cache`
  (tags `operation`, `result=hit|miss|uncacheable`) and the gauge `linguist.ai.cache.hit.ratio`
- **Production**: `SPRING_PROFILES_ACTIVE=prod` (`application-prod.properties`), Docker image `backend/Dockerfile`,
  CORS only for `CORS_ALLOWED_ORIGINS`, security headers (CSP, HSTS, nosniff, frame deny, no referrer). See DEPLOY.md
- Supported languages: `linguist.languages.explanation` (`en,te`, also the interface languages) and
  `linguist.languages.target` (`fr,de`) in `application.properties`
- Errors are always RFC 9457 ProblemDetail (`application/problem+json`)

## Admins

Admins are Supabase users whose `app_metadata` has `"role": "admin"` (only the service role can set it; users can't).
The backend maps that JWT claim to `ROLE_ADMIN` (`SecurityConfig`). Admins may use `/api/admin/**` and
`/actuator/metrics`. Make a user admin (SQL editor, or `psql` on the local Supabase DB), then sign in again:

```sql
UPDATE auth.users SET raw_app_meta_data = raw_app_meta_data || '{"role":"admin"}' WHERE email = 'you@example.com';
```

## Monitoring

- **Logs** are structured JSON (ECS) on the console. Every line of a request carries `requestId` (from the caller's
  `X-Request-Id` header if it looks safe, else a new UUID); the id is returned as `X-Request-Id` and in every
  ProblemDetail error body, so a user's error report can be matched to the logs.
- **Model calls**: `ModelCallLoggingAdvisor` logs one line per call with `ai.client`, `ai.model`,
  `ai.tokens.prompt/completion/total` and `ai.latency_ms` (failures: `ai.error`). Spring AI's Micrometer observations
  appear in `/actuator/metrics` (admins): `gen_ai.client.operation`, `gen_ai.client.token.usage`,
  `spring.ai.chat.client`, `spring.ai.advisor`.
- **Model failures**: 20 s timeout and at most 2 attempts with exponential backoff (`spring.ai.openai.timeout`,
  `spring.ai.openai.max-retries`; Spring AI 2.0's OpenAI module uses the openai-java client, so `spring.ai.retry.*`
  does not apply). A call that still fails returns 503 "The AI tutor is not available right now…"; an invalid
  answer is still asked for once more (502 if it stays invalid).

## Test

```bash
mvn test
```

Docker must be running: integration tests start a `pgvector/pgvector:pg17` container (Testcontainers).
`ChatClient`/`EmbeddingModel` are mocked; no API key is needed.
