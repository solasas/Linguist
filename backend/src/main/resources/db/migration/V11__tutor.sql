-- Text tutor: conversations, their visible history, and the learner's mistakes.
CREATE TABLE conversations (
  id              BIGSERIAL PRIMARY KEY,
  user_id         UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  content_item_id BIGINT REFERENCES content_items(id) ON DELETE SET NULL,  -- null = free conversation
  target_lang     VARCHAR(35) NOT NULL CHECK (target_lang ~ '^[a-z]{2,3}(-[A-Za-z0-9]{2,8})*$'),
  cefr_level      VARCHAR(2) NOT NULL CHECK (cefr_level IN ('A1','A2','B1','B2','C1','C2')),
  created_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX idx_conversations_user ON conversations(user_id, created_at DESC);

-- What the chat screen shows. corrections: on LEARNER rows; model: the model that generated the row's
-- generated content (the tutor's text, or a learner row's corrections).
CREATE TABLE conversation_messages (
  id              BIGSERIAL PRIMARY KEY,
  conversation_id BIGINT NOT NULL REFERENCES conversations(id) ON DELETE CASCADE,
  role            VARCHAR(10) NOT NULL CHECK (role IN ('LEARNER', 'TUTOR')),
  text            TEXT NOT NULL,
  corrections     JSONB,
  follow_up       TEXT,
  model           TEXT,
  created_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
  CHECK (role = 'LEARNER' OR model IS NOT NULL),
  CHECK (corrections IS NULL OR model IS NOT NULL)
);
CREATE INDEX idx_conversation_messages ON conversation_messages(conversation_id, id);

CREATE TABLE learner_mistakes (
  id          BIGSERIAL PRIMARY KEY,
  user_id     UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  lang        VARCHAR(35) NOT NULL CHECK (lang ~ '^[a-z]{2,3}(-[A-Za-z0-9]{2,8})*$'),
  category    VARCHAR(20) NOT NULL CHECK (category IN ('GRAMMAR','VOCABULARY','SPELLING','WORD_ORDER','GENDER',
                                                       'CONJUGATION','PREPOSITION','PUNCTUATION','OTHER')),
  original    TEXT NOT NULL,
  corrected   TEXT NOT NULL,
  explanation TEXT NOT NULL,
  model       TEXT NOT NULL,
  created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX idx_learner_mistakes_recent ON learner_mistakes(user_id, lang, created_at DESC);

-- Spring AI JdbcChatMemoryRepository (the tutor's last-20-messages context), exactly as Spring AI 2.0's
-- schema-postgresql.sql; spring.ai.chat.memory.repository.jdbc.initialize-schema=never.
CREATE TABLE spring_ai_chat_memory (
  conversation_id VARCHAR(36) NOT NULL,
  content         TEXT NOT NULL,
  type            VARCHAR(10) NOT NULL CHECK (type IN ('USER', 'ASSISTANT', 'SYSTEM', 'TOOL')),
  "timestamp"     TIMESTAMP NOT NULL,
  sequence_id     BIGINT NOT NULL
);
CREATE INDEX spring_ai_chat_memory_conversation_id_timestamp_idx ON spring_ai_chat_memory(conversation_id, "timestamp");
CREATE INDEX spring_ai_chat_memory_conversation_id_sequence_id_idx ON spring_ai_chat_memory(conversation_id, sequence_id);
