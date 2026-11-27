-- Articles a learner has opened (GET /api/articles/{id}); the feed leaves them out.
CREATE TABLE article_views (
  user_id         UUID   NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  content_item_id BIGINT NOT NULL REFERENCES content_items(id) ON DELETE CASCADE,
  opened_at       TIMESTAMPTZ NOT NULL DEFAULT now(),
  PRIMARY KEY (user_id, content_item_id)
);
