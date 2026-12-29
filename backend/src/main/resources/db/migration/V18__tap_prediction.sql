-- Predicting which words a learner will look up. Taps and sentences seen are recorded only for learners who turned
-- sharing on; NULL = off (the default). Turning it off deletes their rows in both tables.
ALTER TABLE learner_profiles ADD COLUMN share_taps_since TIMESTAMPTZ;

-- Sentences that stayed on the learner's screen in their original wording. A word seen but not tapped is a "no".
-- cefr_level: the learner's level at that moment (it can change later).
CREATE TABLE sentences_seen (
  user_id         UUID        NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  sentence_id     BIGINT      NOT NULL REFERENCES content_sentences(id) ON DELETE CASCADE,
  content_item_id BIGINT      NOT NULL REFERENCES content_items(id) ON DELETE CASCADE,
  cefr_level      VARCHAR(2)  NOT NULL CHECK (cefr_level IN ('A1','A2','B1','B2','C1','C2')),
  seen_at         TIMESTAMPTZ NOT NULL DEFAULT now(),
  PRIMARY KEY (user_id, sentence_id)
);
CREATE INDEX idx_sentences_seen_sentence ON sentences_seen (sentence_id);

CREATE TABLE word_taps (
  user_id            UUID        NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  sentence_id        BIGINT      NOT NULL REFERENCES content_sentences(id) ON DELETE CASCADE,
  vocabulary_item_id BIGINT      NOT NULL REFERENCES vocabulary_items(id),
  content_item_id    BIGINT      NOT NULL REFERENCES content_items(id) ON DELETE CASCADE,
  tapped_at          TIMESTAMPTZ NOT NULL DEFAULT now(),
  PRIMARY KEY (user_id, sentence_id, vocabulary_item_id)
);
CREATE INDEX idx_word_taps_item ON word_taps (vocabulary_item_id);

-- Written by `linguist-pipeline train-taps`, one row per training. The reader uses the active one, if any;
-- without one it marks words with the rule in KnownWords.
CREATE TABLE tap_models (
  id         BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  trained_at TIMESTAMPTZ      NOT NULL DEFAULT now(),
  base_rate  DOUBLE PRECISION NOT NULL CHECK (base_rate > 0 AND base_rate < 1),
  threshold  DOUBLE PRECISION NOT NULL CHECK (threshold >= 0 AND threshold <= 1),
  weights    JSONB            NOT NULL,
  metrics    JSONB            NOT NULL,
  active     BOOLEAN          NOT NULL DEFAULT false
);
CREATE UNIQUE INDEX idx_tap_models_one_active ON tap_models (active) WHERE active;
