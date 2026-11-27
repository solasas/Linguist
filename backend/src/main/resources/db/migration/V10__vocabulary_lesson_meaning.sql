-- Words saved from a lesson card keep the lesson's short meaning (generated text, so with its model).
ALTER TABLE vocabulary_progress
  ADD COLUMN meaning       TEXT,
  ADD COLUMN meaning_model TEXT,
  ADD CONSTRAINT vocabulary_progress_meaning_model CHECK ((meaning IS NULL) = (meaning_model IS NULL));
