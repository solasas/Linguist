# Linguist

AI language-learning MVP that turns real French, German and Hindi news into personalized lessons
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

**3. Run the pipeline** (fetches the French, German and Hindi feeds seeded in `sources`, then
ingest → enrich → embed; articles go `INGESTED` → `ENRICHED` → `READY`):

```bash
cd pipeline
cp .env.example .env        # then set NVIDIA_API_KEY in .env
uv sync
uv run linguist-pipeline run            # or: run ingest enrich   (skip embeddings)
uv run linguist-pipeline relink         # once, for stories stored before every occurrence of a word was linked
```

Exit code 0 = all fine, 1 = an article failed or a stage crashed, 2 = tables missing (run the backend first).
Each ingest is logged in the `ingestion_jobs` table. Count searchable articles:

```bash
docker compose exec db psql -U linguist -c "SELECT original_lang, count(*) FROM content_items WHERE status = 'READY' GROUP BY 1;"
```

The embedding model and dimensions come from `EMBEDDING_MODEL` / `EMBEDDING_DIMENSIONS`; the backend reads the same
two variables (a pipeline test fails if their defaults differ).

**Run it every 2 hours with cron (local).** `crontab -e`, then add one line (use absolute paths; cron has a minimal
`PATH`, so point at `uv` directly — find it with `which uv`):

```cron
0 */2 * * * cd /path/to/Language_App/pipeline && /path/to/uv run linguist-pipeline run >> /tmp/linguist-pipeline.log 2>&1
```

Docker Desktop must be running, and on macOS the Mac must be awake (cron skips runs while it sleeps).
Check runs with `tail /tmp/linguist-pipeline.log`; remove the line with `crontab -e` to stop.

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

## Going live

- [DEPLOY.md](DEPLOY.md): Render (API web service + pipeline cron job every 2 hours) with Supabase; `render.yaml`.
- [TESTING.md](TESTING.md): checklist for beta testers. Feedback arrives in the `feedback` table
  (in-app Profile > Send feedback, `POST /api/feedback`).
- Android release build: [mobile/README.md](mobile/README.md#release-android).
