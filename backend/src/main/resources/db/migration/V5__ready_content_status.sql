-- The last pipeline stage now marks articles READY (searchable) instead of EMBEDDED.
ALTER TABLE content_items DROP CONSTRAINT content_items_status_check;
UPDATE content_items SET status = 'READY' WHERE status = 'EMBEDDED';
ALTER TABLE content_items
  ADD CONSTRAINT content_items_status_check CHECK (status IN ('INGESTED','ENRICHED','READY','FAILED'));
