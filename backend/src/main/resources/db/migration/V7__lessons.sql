-- AI-generated lessons (one per learner and article) and the learner's graded attempts.
CREATE TABLE lessons (
  id              BIGSERIAL PRIMARY KEY,
  user_id         UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  content_item_id BIGINT NOT NULL REFERENCES content_items(id) ON DELETE CASCADE,
  target_lang     VARCHAR(35) NOT NULL CHECK (target_lang ~ '^[a-z]{2,3}(-[A-Za-z0-9]{2,8})*$'),
  cefr_level      VARCHAR(2) NOT NULL CHECK (cefr_level IN ('A1','A2','B1','B2','C1','C2')),
  payload         JSONB NOT NULL,
  model           TEXT NOT NULL,
  created_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
  UNIQUE (user_id, content_item_id)
);

-- Graded in plain Java; score = share of correct items (0..1).
CREATE TABLE lesson_attempts (
  id           BIGSERIAL PRIMARY KEY,
  lesson_id    BIGINT NOT NULL REFERENCES lessons(id) ON DELETE CASCADE,
  user_id      UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  answers      JSONB NOT NULL,
  score        REAL NOT NULL CHECK (score >= 0 AND score <= 1),
  completed_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX idx_lesson_attempts_lesson ON lesson_attempts(lesson_id, user_id);
