-- Grammatical gender of a noun, decided by /pipeline (genders.py) from all its uses in the stored articles.
-- NULL = not a noun, no clear evidence, or a language without a model (Hindi): the app then shows no article.
ALTER TABLE vocabulary_items
  ADD COLUMN gender VARCHAR(9) CHECK (gender IN ('masculine', 'feminine', 'neuter'));
