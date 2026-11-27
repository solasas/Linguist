-- What the app calls the learner ("Your edition, Priya."). Optional; set in onboarding.
ALTER TABLE learner_profiles
  ADD COLUMN display_name VARCHAR(40) CHECK (display_name IS NULL OR length(btrim(display_name)) BETWEEN 1 AND 40);
