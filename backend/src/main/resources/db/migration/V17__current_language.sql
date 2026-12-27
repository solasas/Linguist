-- The language a learner is studying now is the one selected last. NULL = never switched; then it is the
-- language added first, as before.
ALTER TABLE learner_languages ADD COLUMN selected_at TIMESTAMPTZ;
