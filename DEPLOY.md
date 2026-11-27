# Deploying Linguist (Render + Supabase)

Three pieces: **Supabase** (Postgres + pgvector + Auth), the **API** (Render web service, Docker, `backend/Dockerfile`)
and the **pipeline** (Render cron job, Docker, `pipeline/Dockerfile`, every 2 hours). `render.yaml` describes the two
Render services; secrets are typed into the Render dashboard, never committed.

> **Models:** chat `nvidia/nemotron-3.5-lightning-30b-a3b` (thinking off), embeddings `nvidia/nemotron-3.5-embed-1b`
> at 1024 dimensions (the earlier `meta/llama-3.3-70b-instruct` and `nvidia/nv-embedqa-e5-v5` reached end of life in
> August 2026). NVIDIA retires models: if calls start failing with 410 Gone, pick a successor. A different embedding
> model needs the same `EMBEDDING_MODEL` in both services, a Flyway migration if its dimensions differ from 1024
> (`vector_store`), and re-embedding (see CLAUDE.md).

## 1. Supabase

1. Create a project. In **Database > Extensions** enable `vector` (Flyway's `V1__init.sql` also runs
   `CREATE EXTENSION IF NOT EXISTS vector`).
2. **Authentication > Providers**: email on (decide on email confirmation for the beta); for Google, add the client
   ID/secret. **URL Configuration > Redirect URLs**: add `io.linguist.app://login-callback`.
3. Use the asymmetric JWT signing keys (default for new projects): the API verifies tokens with the project's JWKS.
4. **Connect** > *Session pooler* (port 5432, IPv4): note host, user (`postgres.<project-ref>`) and password. Use the
   session pooler, not the transaction pooler (6543), which breaks JDBC prepared statements.
5. Admins: after your first sign-in, run in the SQL editor
   `UPDATE auth.users SET raw_app_meta_data = raw_app_meta_data || '{"role":"admin"}' WHERE email = 'you@…';`

## 2. API (Render web service)

Render > **New > Blueprint** > this repository. For `linguist-backend` fill in:

| Variable | Value |
|---|---|
| `SPRING_PROFILES_ACTIVE` | `prod` (set by the blueprint) |
| `DB_URL` | `jdbc:postgresql://<pooler-host>:5432/postgres?sslmode=require` |
| `DB_USER` / `DB_PASSWORD` | `postgres.<project-ref>` / database password |
| `SUPABASE_URL` | `https://<project-ref>.supabase.co` |
| `NVIDIA_API_KEY` | your key |
| `NVIDIA_CHAT_MODEL` | optional, default `nvidia/nemotron-3.5-lightning-30b-a3b` |
| `EMBEDDING_MODEL`, `EMBEDDING_DIMENSIONS` | same values as the pipeline |
| `AI_CALLS_PER_DAY`, `RATE_LIMIT_PER_MINUTE` | 200 / 60 (defaults) |
| `CORS_ALLOWED_ORIGINS` | empty (only a browser front end would need it) |
| `DB_POOL_SIZE` | 10; keep `pool size x instances` below Supabase's connection limit |

- **Flyway runs on startup** and migrates the schema before the app accepts traffic; Render's health check
  (`/actuator/health/readiness`) waits for it. Never edit an applied migration; deploy a new `V<n>__…sql`.
- The `prod` profile: proxy headers trusted (client IP for rate limiting), graceful shutdown, Hikari pool settings,
  no Swagger/API docs, health + admin-only metrics. Logs are JSON with a `requestId` per request.
- Rate limits are kept in memory per instance: with more than one instance each enforces 60/min on its own.
- Check: `curl https://<service>.onrender.com/api/health` → `{"status":"UP","database":"UP",…}`.

## 3. Pipeline (Render cron job)

`linguist-pipeline` runs `linguist-pipeline run` (ingest → enrich → embed) every 2 hours and exits.

| Variable | Value |
|---|---|
| `DATABASE_URL` | `postgresql+psycopg://postgres.<ref>:<password>@<pooler-host>:5432/postgres?sslmode=require` |
| `NVIDIA_API_KEY` | your key |
| `EMBEDDING_MODEL`, `EMBEDDING_DIMENSIONS` | same as the API |

- Deploy the API first: the pipeline only reads and writes rows and stops with exit code 2 if the tables are missing.
- Exit codes: 0 ok, 1 a stage failed (see the job's logs), 2 schema missing.
- First run: trigger it manually (**Trigger Run**) and check `SELECT status, count(*) FROM content_items GROUP BY 1`.

## Railway instead

Same images: a service from `backend/` (Dockerfile, variables as above, health check path `/actuator/health/readiness`)
and a second service from `pipeline/` with **Cron Schedule** `0 */2 * * *`. Railway sets `PORT`; the API reads it.

## Build and run the images locally

```bash
docker build -t linguist-backend backend
docker run --rm -p 8080:8080 -e SPRING_PROFILES_ACTIVE=prod \
  -e DB_URL=jdbc:postgresql://host.docker.internal:5433/linguist -e DB_PASSWORD=linguist \
  -e NVIDIA_API_KEY=... -e SUPABASE_URL=http://host.docker.internal:54321 linguist-backend
docker build -t linguist-pipeline pipeline
docker run --rm --env-file pipeline/.env -e DATABASE_URL=postgresql+psycopg://linguist:linguist@host.docker.internal:5433/linguist linguist-pipeline
```

The API image runs as a non-root user from Spring Boot's layered jar (dependencies, loader, snapshots, application);
`mvn spring-boot:build-image` (Buildpacks) also works if you prefer it.
