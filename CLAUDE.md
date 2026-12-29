# Linguist — AI language-learning MVP

Turns real news articles into personalized lessons.

## MVP scope
- Explanations in English (`en`, later Telugu `te`); target languages French (`fr`), German (`de`) and Hindi (`hi`).
- Content: French, German and Hindi news from RSS feeds only (sources seeded by Flyway `V2__seed_sources.sql`, `V16__hindi_sources.sql`).
- Features: onboarding, personalized feed, AI article reader (tap-to-translate, sentence explanations,
  summaries), vocabulary flashcards with spaced repetition, AI-generated lessons, text AI tutor chat,
  progress screen.
- Levels follow CEFR (A1–C2).
- Model provider: NVIDIA (OpenAI-compatible API, `https://integrate.api.nvidia.com/v1`).
  Embeddings: `nvidia/nemotron-3.5-embed-1b` at 1024 dims (requested via `dimensions`; fixed in `vector_store`).
  Chat: `nvidia/nemotron-3.5-lightning-30b-a3b`, thinking off. Chat provider may change later;
  changing the embedding model requires a migration + re-embedding.

## Layout
One PostgreSQL + pgvector database (Supabase; local via `docker-compose.yml`) shared by:

### /pipeline — Python content worker (batch job, no web server)
- Python 3.12, uv, SQLAlchemy 2, Pydantic v2.
- feedparser + httpx, trafilatura, lingua-py, spaCy `fr_core_news_sm` + `de_core_news_sm` (Hindi has no model: plain code in `hindi.py`), wordfreq, tenacity (HTTP retries).
- Embeddings via the provider's Python SDK, same model and dimensions as the backend's Spring AI config.
- One command on a schedule: ingest → enrich → embed, driven by `content_items.status`
  (`INGESTED` → `ENRICHED` → `READY`, or `FAILED`).
- Layout: `pipeline/pipeline/{config,db,ingest,enrich,embed,main}.py`; config via pydantic-settings (`pipeline/.env`).
- `db.py` mirrors the Flyway tables (no create_all); `check_schema()` stops the run if tables are missing.
- Each run is recorded in `ingestion_jobs`.
- Only reads/writes rows. Never creates or alters tables.

### /backend — Spring Boot API (no NLP libraries)
- Java 21, Spring Boot 4.0.x, Maven. Web MVC, Data JPA, Validation, Flyway, springdoc-openapi, Cache, Actuator.
- Security: OAuth2 Resource Server validating Supabase JWTs.
- Flyway owns the whole schema (`src/main/resources/db/migration`, currently a single `V1__init.sql`),
  including pipeline tables. Hibernate `ddl-auto=validate`. Never edit an applied migration; add a new one.
- Spring AI 2.0.x via `spring-ai-bom`:
  - ChatClient for all LLM calls, configured once in `AiConfig`.
  - Structured output: always `.call().entity(SomeRecord.class)`. Never parse JSON by hand.
  - Prompts: StringTemplate files in `src/main/resources/prompts/*.st`, filled with PromptTemplate.
  - EmbeddingModel only to embed search queries and learner interests.
  - PgVectorStore reads `vector_store` filled by the pipeline (`initialize-schema: false`).
  - Tutor memory: ChatMemory + JdbcChatMemoryRepository + MessageChatMemoryAdvisor.
  - Provider chosen by starter + application.properties only.
- Tests: JUnit 5, Testcontainers (`pgvector/pgvector:pg17`), Mockito. Mock ChatClient and EmbeddingModel in unit tests.

### /mobile — Flutter (latest stable), Riverpod, go_router, dio, supabase_flutter.

## Rules
- Backend packages by feature under `com.linguist`: config, auth, profile, content, ai, reader, lesson,
  vocab, tutor, progress.
- Only the `ai` package talks to Spring AI. DTOs are Java records with Bean Validation.
  Entities never leave the service layer.
- No Java NLP libraries in the backend. Language processing happens in /pipeline and is stored in the DB.
- Languages are BCP 47 tags (`fr`, `en`, `te`), never names.
- Original article text is stored separately from translations and generated explanations;
  every generated record stores the model name.
- Plain code for validation, scoring, scheduling, grading. LLM only for explanation and generation.
- Validate every structured LLM result and retry once on invalid output.
- Backend errors: one format, `@RestControllerAdvice` with `ProblemDetail`.
- Tests for every module (pytest in /pipeline, JUnit in /backend), kept passing.
- Keep changes small. After each task report: what changed, how to run, how to test.
- Ask before adding a dependency or changing the database schema.

## Commands
- Database: `docker compose up -d db` (host port 5433; a local PostgreSQL 18 install uses 5432)
- Backend run: `cd backend && DB_PASSWORD=linguist NVIDIA_API_KEY=... mvn spring-boot:run`
- Backend tests (Docker required): `cd backend && mvn test`
- Order: start DB → run backend once (Flyway creates tables) → run pipeline. See README.md.
- Backend env (secrets from env only): `DB_PASSWORD`, `NVIDIA_API_KEY` (required); `SUPABASE_URL`
  (default local Supabase CLI `http://127.0.0.1:54321`), optional `NVIDIA_CHAT_MODEL`, `DB_URL`/`DB_USER`.
- Mobile run: `cd mobile && flutter run --dart-define-from-file=env.json` (copy `env.example.json`;
  Android emulator needs `API_BASE_URL=http://10.0.2.2:8080`)
- Mobile tests: `cd mobile && flutter analyze && flutter test`
- Pipeline setup: `cd pipeline && cp .env.example .env && uv sync`
- Pipeline run (all stages, or name some: `ingest enrich embed`): `cd pipeline && uv run linguist-pipeline run`
- Train the tap model (which words a learner will look up; `taps.py`, inputs mirrored in the backend's `TapFeatures`):
  `cd pipeline && uv run linguist-pipeline train-taps`
- Website text (licence notices, video messages, links to other stories) is removed by the rules in `clean.py` during
  ingest; `cd pipeline && uv run linguist-pipeline clean` applies them to stored stories. Ingest logs a warning when a
  source repeats a paragraph no rule covers.
- Noun genders (der/die/das, le/la): decided by `genders.py` after each enrich stage, stored in
  `vocabulary_items.gender`, served by the backend's `NounGenders`; never the LLM's guess. NULL = show no article.
- Pipeline tests: `cd pipeline && uv run pytest` (needs the DB; builds a separate `linguist_pipeline_test` DB
  from the Flyway SQL files; `test_schema.py` also checks the configured DB, so run the backend once first)
