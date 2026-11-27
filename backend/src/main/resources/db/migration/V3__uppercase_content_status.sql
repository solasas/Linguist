-- content_items.status uses the same values as the backend's ContentStatus enum.
ALTER TABLE content_items DROP CONSTRAINT content_items_status_check;
UPDATE content_items SET status = upper(status);
ALTER TABLE content_items
  ALTER COLUMN status SET DEFAULT 'INGESTED',
  ADD CONSTRAINT content_items_status_check CHECK (status IN ('INGESTED','ENRICHED','EMBEDDED','FAILED'));
