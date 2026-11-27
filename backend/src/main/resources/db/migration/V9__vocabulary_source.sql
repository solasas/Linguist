-- Where a saved word came from, and the WordMeaning (llm_cache row) the learner saw when saving it.
-- SET NULL: re-enriching an article replaces its sentences; the saved word stays.
ALTER TABLE vocabulary_progress
  ADD COLUMN source_content_item_id BIGINT REFERENCES content_items(id) ON DELETE SET NULL,
  ADD COLUMN source_sentence_id     BIGINT REFERENCES content_sentences(id) ON DELETE SET NULL,
  ADD COLUMN surface_form           TEXT,
  ADD COLUMN meaning_cache_key      CHAR(64);
