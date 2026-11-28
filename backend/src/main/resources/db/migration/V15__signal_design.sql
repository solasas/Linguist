-- Tutor messages carry a translation into the learner's explanation language (generated with the reply,
-- covered by the row's model). Older rows have none.
ALTER TABLE conversation_messages ADD COLUMN translation TEXT;

-- When a word was saved ("saved 3 days ago" on flashcards). Existing rows get the migration time.
ALTER TABLE vocabulary_progress ADD COLUMN created_at TIMESTAMPTZ NOT NULL DEFAULT now();
