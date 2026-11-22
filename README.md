# Linguist

AI language-learning MVP that turns real French and German news into personalized lessons
(explanations in English; CEFR levels A1–C2).

| Folder | What it is |
|---|---|
| [`backend/`](backend/README.md) | Spring Boot API. **Owns the database schema** (Flyway). |
| [`pipeline/`](pipeline/) | Python batch job: RSS → clean text → NLP → embeddings. Only reads/writes rows. |
| [`mobile/`](mobile/) | Flutter app (Riverpod, go_router, dio, Supabase Auth). |

All three share one PostgreSQL + pgvector database (Supabase in production, Docker locally).

## Run it locally — in this order

**1. Start the database** (Docker Desktop must be running; host port **5433**):

```bash
docker compose up -d --wait db
```

**2. Run the backend once.** Flyway creates every table on startup — the pipeline cannot run before this.

```bash
cd backend
export DB_PASSWORD=linguist NVIDIA_API_KEY=nvapi-...   # see backend/README.md for all variables
mvn spring-boot:run
```

Check it: `curl localhost:8080/api/health` → `{"status":"UP","database":"UP",...}`.

**3. Run the pipeline** (fetches the French and German feeds seeded in `sources`, enriches and embeds the articles):

```bash
cd pipeline
cp .env.example .env        # then set NVIDIA_API_KEY in .env
uv sync
uv run linguist-pipeline run            # or: run ingest enrich   (skip embeddings)
```

If the tables are missing it stops with a message telling you to run the backend first.
Each run is logged in the `ingestion_jobs` table. Schedule it with cron, e.g. hourly:
`0 * * * * cd /path/to/pipeline && uv run linguist-pipeline run`.

**4. Run the app** (needs a Supabase project for sign-in):

```bash
cd mobile
cp env.example.json env.json   # fill in SUPABASE_URL and SUPABASE_PUBLISHABLE_KEY
flutter run --dart-define-from-file=env.json
```

## Tests

```bash
cd backend && mvn test                                  # Docker needed (Testcontainers)
cd pipeline && uv run pytest                            # needs step 1 (and step 2 for test_schema)
cd mobile && flutter analyze && flutter test
```
# storiva
