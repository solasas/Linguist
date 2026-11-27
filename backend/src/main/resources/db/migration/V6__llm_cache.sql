-- Generated AI answers (explanations, word meanings, summaries), so the same request never calls the model twice.
-- cache_key = SHA-256 of operation + inputs + explanation language + level + model + prompt template hash
-- (computed in com.linguist.ai.LlmCacheService). Original article text stays in content_items/content_sentences.
CREATE TABLE llm_cache (
  cache_key  CHAR(64) PRIMARY KEY,
  operation  VARCHAR(32) NOT NULL,
  value      JSONB NOT NULL,
  model      TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
