-- Model calls per learner per UTC day, for the daily AI budget (ai.AiBudget). Cache hits are not counted.
CREATE TABLE ai_usage (
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  day     DATE NOT NULL,
  calls   INT  NOT NULL DEFAULT 0 CHECK (calls >= 0),
  PRIMARY KEY (user_id, day)
);

-- "Send feedback" from the app (beta testers).
CREATE TABLE feedback (
  id          BIGSERIAL PRIMARY KEY,
  user_id     UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  category    VARCHAR(16) NOT NULL CHECK (category IN ('BUG', 'IDEA', 'CONTENT', 'OTHER')),
  message     TEXT NOT NULL CHECK (length(message) BETWEEN 1 AND 2000),
  screen      VARCHAR(64),
  app_version VARCHAR(32),
  platform    VARCHAR(16),
  created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX idx_feedback_created ON feedback(created_at DESC);
