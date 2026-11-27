-- News RSS sources read by /pipeline. Add or deactivate feeds with a new migration.
-- ON CONFLICT keeps this safe on databases where a source was already added by hand.
INSERT INTO sources (name, feed_url, lang, active) VALUES
  -- German
  ('Deutsche Welle',   'https://rss.dw.com/xml/rss-de-all',                  'de', TRUE),
  ('Tagesschau',       'https://www.tagesschau.de/index~rss2.xml',           'de', TRUE),
  ('Der Spiegel',      'https://www.spiegel.de/schlagzeilen/index.rss',      'de', TRUE),
  ('Die Zeit',         'https://newsfeed.zeit.de/index',                     'de', TRUE),
  ('Deutschlandfunk',  'https://www.deutschlandfunk.de/nachrichten-100.rss', 'de', TRUE),
  -- French
  ('France 24',        'https://www.france24.com/fr/rss',                    'fr', TRUE),
  ('franceinfo',       'https://www.francetvinfo.fr/titres.rss',             'fr', TRUE),
  ('RFI',              'https://www.rfi.fr/fr/rss',                          'fr', TRUE),
  ('Le Monde',         'https://www.lemonde.fr/rss/une.xml',                 'fr', TRUE),
  ('20 Minutes',       'https://www.20minutes.fr/feeds/rss-une.xml',         'fr', TRUE)
ON CONFLICT (feed_url) DO NOTHING;
