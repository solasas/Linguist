-- Die Zeit answers article downloads with 403 (blocks automated clients) and Le Monde's
-- articles are paywalled previews under the 150-word minimum, so neither produces content.
-- Deactivated rather than deleted so they can be re-enabled with a later migration.
UPDATE sources SET active = FALSE
WHERE feed_url IN ('https://newsfeed.zeit.de/index', 'https://www.lemonde.fr/rss/une.xml');
