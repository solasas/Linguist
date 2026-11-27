-- Time spent learning, recorded by the app (reading, lessons, reviews, tutor chat). ended_at null = still open.
CREATE TABLE learning_sessions (
  id         BIGSERIAL PRIMARY KEY,
  user_id    UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  kind       VARCHAR(16) NOT NULL CHECK (kind IN ('READING', 'LESSON', 'REVIEW', 'CHAT')),
  started_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  ended_at   TIMESTAMPTZ,
  CHECK (ended_at IS NULL OR ended_at >= started_at)
);
CREATE INDEX idx_learning_sessions_user ON learning_sessions(user_id, started_at DESC);

-- A tutor chat that practises one kind of mistake (from the Progress tab's weak areas).
ALTER TABLE conversations ADD COLUMN focus_category VARCHAR(20)
  CHECK (focus_category IN ('GRAMMAR','VOCABULARY','SPELLING','WORD_ORDER','GENDER','CONJUGATION','PREPOSITION',
                            'PUNCTUATION','OTHER'));
