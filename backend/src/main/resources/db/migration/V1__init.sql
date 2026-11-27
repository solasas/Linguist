-- Single source of truth for the database schema. /pipeline only reads and writes rows.
CREATE EXTENSION IF NOT EXISTS vector;

-- ---------------------------------------------------------------- learners
-- id = Supabase auth user id (JWT "sub")
CREATE TABLE users (
  id         UUID PRIMARY KEY,
  email      TEXT NOT NULL UNIQUE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE learner_profiles (
  user_id            UUID PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
  explanation_lang   VARCHAR(35) NOT NULL CHECK (explanation_lang ~ '^[a-z]{2,3}(-[A-Za-z0-9]{2,8})*$'),
  interface_lang     VARCHAR(35) NOT NULL CHECK (interface_lang ~ '^[a-z]{2,3}(-[A-Za-z0-9]{2,8})*$'),
  interests          TEXT[] NOT NULL DEFAULT '{}',
  daily_goal_minutes INT NOT NULL CHECK (daily_goal_minutes BETWEEN 5 AND 120),
  interest_embedding VECTOR(1024),   -- same model as vector_store
  embedding_model    TEXT,           -- model that produced interest_embedding
  CHECK ((interest_embedding IS NULL) = (embedding_model IS NULL))
);

CREATE TABLE learner_languages (
  id          BIGSERIAL PRIMARY KEY,
  user_id     UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  target_lang VARCHAR(35) NOT NULL CHECK (target_lang ~ '^[a-z]{2,3}(-[A-Za-z0-9]{2,8})*$'),
  cefr_level  VARCHAR(2) NOT NULL CHECK (cefr_level IN ('A1','A2','B1','B2','C1','C2')),
  created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
  UNIQUE (user_id, target_lang)
);

-- ---------------------------------------------------------------- content (written by /pipeline)
CREATE TABLE sources (
  id       BIGSERIAL PRIMARY KEY,
  name     TEXT NOT NULL,
  feed_url TEXT NOT NULL UNIQUE,
  lang     VARCHAR(35) NOT NULL CHECK (lang ~ '^[a-z]{2,3}(-[A-Za-z0-9]{2,8})*$'),
  active   BOOLEAN NOT NULL DEFAULT TRUE
);

-- Original text only; translations and explanations live in their own tables.
CREATE TABLE content_items (
  id               BIGSERIAL PRIMARY KEY,
  source_id        BIGINT NOT NULL REFERENCES sources(id),
  url              TEXT NOT NULL UNIQUE,
  title            TEXT NOT NULL,
  original_lang    VARCHAR(35) NOT NULL CHECK (original_lang ~ '^[a-z]{2,3}(-[A-Za-z0-9]{2,8})*$'),
  published_at     TIMESTAMPTZ,
  clean_text       TEXT NOT NULL,
  content_hash     CHAR(64) NOT NULL UNIQUE,
  difficulty_score REAL,
  cefr_estimate    VARCHAR(2) CHECK (cefr_estimate IN ('A1','A2','B1','B2','C1','C2')),
  status           VARCHAR(16) NOT NULL DEFAULT 'ingested'
                   CHECK (status IN ('ingested','enriched','embedded','failed')),
  created_at       TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX idx_content_items_status ON content_items(status);
CREATE INDEX idx_content_items_feed ON content_items(original_lang, cefr_estimate, published_at DESC);

-- Offsets point into content_items.clean_text
CREATE TABLE content_sentences (
  id              BIGSERIAL PRIMARY KEY,
  content_item_id BIGINT NOT NULL REFERENCES content_items(id) ON DELETE CASCADE,
  position        INT NOT NULL,
  text            TEXT NOT NULL,
  char_start      INT NOT NULL,
  char_end        INT NOT NULL,
  UNIQUE (content_item_id, position)
);

-- ---------------------------------------------------------------- vocabulary
CREATE TABLE vocabulary_items (
  id             BIGSERIAL PRIMARY KEY,
  lang           VARCHAR(35) NOT NULL CHECK (lang ~ '^[a-z]{2,3}(-[A-Za-z0-9]{2,8})*$'),
  lemma          TEXT NOT NULL,
  pos            VARCHAR(8) NOT NULL,   -- Universal POS tag
  frequency_rank INT,                   -- 1 = most frequent (wordfreq); NULL = outside the ranked list
  UNIQUE (lang, lemma, pos)
);

-- Each word occurrence in an article. Offsets point into content_sentences.text (tap-to-translate).
CREATE TABLE content_vocabulary (
  id                 BIGSERIAL PRIMARY KEY,
  content_item_id    BIGINT NOT NULL REFERENCES content_items(id) ON DELETE CASCADE,
  vocabulary_item_id BIGINT NOT NULL REFERENCES vocabulary_items(id),
  sentence_id        BIGINT NOT NULL REFERENCES content_sentences(id) ON DELETE CASCADE,
  surface_form       TEXT NOT NULL,
  char_start         INT NOT NULL,
  char_end           INT NOT NULL
);
CREATE INDEX idx_content_vocabulary_item ON content_vocabulary(content_item_id);
CREATE INDEX idx_content_vocabulary_sentence ON content_vocabulary(sentence_id);
CREATE INDEX idx_content_vocabulary_vocab ON content_vocabulary(vocabulary_item_id);

-- Spaced repetition state (SM-2 style), computed in plain code.
CREATE TABLE vocabulary_progress (
  id                 BIGSERIAL PRIMARY KEY,
  user_id            UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  vocabulary_item_id BIGINT NOT NULL REFERENCES vocabulary_items(id),
  ease               REAL NOT NULL DEFAULT 2.5 CHECK (ease >= 1.3),
  interval_days      INT NOT NULL DEFAULT 0 CHECK (interval_days >= 0),
  repetitions        INT NOT NULL DEFAULT 0 CHECK (repetitions >= 0),
  due_at             TIMESTAMPTZ NOT NULL DEFAULT now(),
  last_reviewed_at   TIMESTAMPTZ,
  UNIQUE (user_id, vocabulary_item_id)
);
CREATE INDEX idx_vocabulary_progress_due ON vocabulary_progress(user_id, due_at);

-- ---------------------------------------------------------------- pipeline runs
CREATE TABLE ingestion_jobs (
  id          BIGSERIAL PRIMARY KEY,
  started_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
  finished_at TIMESTAMPTZ,
  status      VARCHAR(16) NOT NULL DEFAULT 'running' CHECK (status IN ('running','succeeded','failed')),
  items_found INT NOT NULL DEFAULT 0,
  items_added INT NOT NULL DEFAULT 0,
  error       TEXT
);

-- ---------------------------------------------------------------- embeddings
-- Exactly Spring AI PgVectorStore's layout (spring.ai.vectorstore.pgvector.initialize-schema=false).
-- metadata: {content_item_id, chunk_index, lang, cefr_estimate, embedding_model}
-- 1024 dims = nvidia/nv-embedqa-e5-v5
CREATE TABLE vector_store (
  id        UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  content   TEXT,
  metadata  JSON,
  embedding VECTOR(1024)
);
CREATE INDEX spring_ai_vector_index ON vector_store USING hnsw (embedding vector_cosine_ops);
