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
| `NVIDIA_CHAT_MODEL` | no | `meta/llama-3.3-70b-instruct` | Chat model |
| `EMBEDDING_MODEL` | no | `nvidia/nv-embedqa-e5-v5` | Embedding model for search queries — must be the pipeline's value (same variable in `pipeline/.env`) |
| `EMBEDDING_DIMENSIONS` | no | `1024` | Must equal `vector_store`'s `VECTOR(1024)`; changing it needs a migration + re-embedding |
| `SUPABASE_URL` | no | `http://127.0.0.1:54321` | Supabase project URL; JWTs are verified via its JWKS |

The model provider is chosen by the starter in `pom.xml` (`spring-ai-starter-model-openai`, pointed at
NVIDIA) and `application.properties` only. Embeddings use `nvidia/nv-embedqa-e5-v5` (1024 dims) with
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
- `GET /api/articles/{id}/summary` — summary in the explanation language + simplified version in the article's language
- Reader answers use the learner's explanation language and their level in the article's language (else the
  article's estimate). They are cached in `llm_cache`, so a repeated request never calls the model again; an
  invalid model answer is retried once, then returns 502. Prompts: `src/main/resources/prompts/*.st`
  (editing one gives fresh answers, since the template hash is part of the cache key).
- `POST /api/articles/{id}/lesson` — the learner's lesson for the article: 200 if it exists, 201 if generated now.
  5 vocabulary items, a grammar note, 5 multiple-choice questions, 2 fill-in-blanks (answers are not included).
  Every vocabulary sentence and the grammar example must occur in the article and correctIndex must be 0–3;
  otherwise the lesson is generated once more, then bad items are dropped (so a lesson can hold fewer items).
- `POST /api/lessons/{id}/attempt` — `{"answers":{"questions":[0,2,1,3,0],"fillInBlank":["Kunden","teurer"]}}`
  (`null` = unanswered). Graded in plain Java; returns the score (0–1) and per-item results with explanations.
- Supported languages: `linguist.languages.explanation` (`en,te`, also the interface languages) and
  `linguist.languages.target` (`fr,de`) in `application.properties`
- Errors are always RFC 9457 ProblemDetail (`application/problem+json`)

## Test

```bash
mvn test
```

Docker must be running: integration tests start a `pgvector/pgvector:pg17` container (Testcontainers).
`ChatClient`/`EmbeddingModel` are mocked; no API key is needed.
