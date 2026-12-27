-- Hindi news, so Hindi can be learned like German and French. Checked on 2026-12-28 with the pipeline's own
-- downloader: these feeds link to full articles whose text extracts cleanly. Left out: DW Hindi (empty feed),
-- Jagran and Navbharat Times (feed gone), Dainik Bhaskar and Amar Ujala (menus or raw data in the text).
INSERT INTO sources (name, feed_url, lang, active) VALUES
  ('BBC Hindi',  'https://feeds.bbci.co.uk/hindi/rss.xml',              'hi', TRUE),
  ('NDTV India', 'https://feeds.feedburner.com/ndtvkhabar-latest',      'hi', TRUE),
  ('Aaj Tak',    'https://www.aajtak.in/rssfeeds/?id=home',             'hi', TRUE)
ON CONFLICT (feed_url) DO NOTHING;
