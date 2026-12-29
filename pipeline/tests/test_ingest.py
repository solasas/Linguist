"""Ingest tests. No live network: every HTTP call is answered from tests/fixtures by httpx.MockTransport."""

import unicodedata
from pathlib import Path

import httpx
import pytest
from sqlalchemy import select, update
from tenacity import wait_none

from pipeline.db import ContentStatus, content_items, ingestion_jobs, sources
from pipeline.ingest import (
    Fetcher, content_hash, detect_language, detector, extract_text, ingest, is_retryable, normalize_text,
    word_count,
)

from conftest import add_source

FIXTURES = Path(__file__).parent / "fixtures"
DE_FEED = "https://news.example.de/feed.xml"
FR_FEED = "https://news.example.fr/feed.xml"


def fixture(name: str) -> bytes:
    return (FIXTURES / name).read_bytes()


ROUTES: dict[str, bytes] = {
    DE_FEED: fixture("feed_de.xml"),
    "https://news.example.de/nahverkehr": fixture("article_de.html"),
    "https://news.example.de/english": fixture("article_en.html"),
    "https://news.example.de/kurz": fixture("article_short.html"),
    "https://news.example.de/nahverkehr-kopie": fixture("article_de_copy.html"),
    FR_FEED: fixture("feed_fr.xml"),
    "https://news.example.fr/allemand": fixture("article_de.html"),
}


class FakeWeb:
    """Serves ROUTES (404 otherwise). `script[url]` lists outcomes to return first: an int status or an exception."""

    def __init__(self, routes=None, script=None):
        self.routes = dict(ROUTES if routes is None else routes)
        self.script = {url: list(outcomes) for url, outcomes in (script or {}).items()}
        self.calls: dict[str, int] = {}

    def handler(self, request: httpx.Request) -> httpx.Response:
        url = str(request.url)
        self.calls[url] = self.calls.get(url, 0) + 1
        if self.script.get(url):
            outcome = self.script[url].pop(0)
            if isinstance(outcome, Exception):
                raise outcome
            return httpx.Response(outcome)
        body = self.routes.get(url)
        return httpx.Response(200, content=body) if body is not None else httpx.Response(404)

    def fetcher(self) -> Fetcher:
        return Fetcher(httpx.Client(transport=httpx.MockTransport(self.handler)), wait=wait_none())


def items(db):
    with db.connect() as conn:
        return conn.execute(select(content_items).order_by(content_items.c.id)).all()


def jobs(db):
    with db.connect() as conn:
        return conn.execute(select(ingestion_jobs).order_by(ingestion_jobs.c.id)).all()


# ------------------------------------------------------------------ text helpers

def test_normalize_text_applies_nfc_and_collapses_whitespace():
    decomposed = unicodedata.normalize("NFD", "Grüße  aus Köln\t \n\n\n  zweiter   Absatz ")
    assert normalize_text(decomposed) == "Grüße aus Köln\n\nzweiter Absatz"
    assert unicodedata.is_normalized("NFC", normalize_text(decomposed))


def test_hash_is_identical_for_the_messy_nfd_copy_of_an_article():
    clean = normalize_text(extract_text(fixture("article_de.html").decode(), "https://x"))
    messy = normalize_text(extract_text(fixture("article_de_copy.html").decode(), "https://y"))
    assert content_hash(clean) == content_hash(messy)


def test_extraction_drops_navigation_and_footer():
    text = extract_text(fixture("article_de.html").decode(), "https://x")
    assert "Bundesregierung" in text
    assert "NAVIGATION-BOILERPLATE" not in text and "FOOTER-BOILERPLATE" not in text


def test_fixture_sizes_straddle_the_150_word_limit():
    assert word_count(normalize_text(extract_text(fixture("article_de.html").decode(), "https://x"))) >= 150
    assert word_count(normalize_text(extract_text(fixture("article_short.html").decode(), "https://x"))) < 150


def test_language_detection_is_limited_and_built_once():
    assert detect_language(fixture("article_de.html").decode()) == "de"
    assert detect_language(fixture("article_en.html").decode()) == "en"
    assert detect_language("Le gouvernement a présenté mardi un nouveau plan pour les transports publics.") == "fr"
    assert detector() is detector()


# ------------------------------------------------------------------ retries

@pytest.mark.parametrize("exc, retry", [
    (httpx.ConnectTimeout("t"), True),
    (httpx.ReadTimeout("t"), True),
    (httpx.HTTPStatusError("503", request=httpx.Request("GET", "https://x"), response=httpx.Response(503)), True),
    (httpx.HTTPStatusError("429", request=httpx.Request("GET", "https://x"), response=httpx.Response(429)), True),
    (httpx.HTTPStatusError("404", request=httpx.Request("GET", "https://x"), response=httpx.Response(404)), False),
    (ValueError("bug"), False),
])
def test_retryable_errors(exc, retry):
    assert is_retryable(exc) is retry


def test_fetcher_retries_transient_failures_then_succeeds():
    web = FakeWeb(script={DE_FEED: [httpx.ConnectTimeout("slow"), 503]})
    assert web.fetcher().get(DE_FEED).status_code == 200
    assert web.calls[DE_FEED] == 3


def test_fetcher_gives_up_after_three_retries():
    web = FakeWeb(script={DE_FEED: [503] * 10})
    with pytest.raises(httpx.HTTPStatusError):
        web.fetcher().get(DE_FEED)
    assert web.calls[DE_FEED] == 4  # first attempt + 3 retries


def test_fetcher_does_not_retry_404():
    web = FakeWeb()
    with pytest.raises(httpx.HTTPStatusError):
        web.fetcher().get("https://news.example.de/geloescht")
    assert web.calls["https://news.example.de/geloescht"] == 1


# ------------------------------------------------------------------ ingest

def test_ingest_stores_only_new_long_articles_in_the_source_language(db):
    de_source = add_source(db, DE_FEED, "de")
    add_source(db, FR_FEED, "fr")

    result = ingest(db, FakeWeb().fetcher())

    assert (result.sources, result.found, result.added) == (2, 7, 1)
    assert result.skipped == {
        "wrong_language": 2,          # English article in the German feed; German article in the French feed
        "too_short": 1,
        "duplicate_hash": 1,          # NFD/whitespace copy of the first article under another URL
        "download_error": 1,          # 404
        "missing_link_or_title": 1,
    }
    [item] = items(db)
    assert item.source_id == de_source
    assert item.url == "https://news.example.de/nahverkehr"
    assert item.title == "Neuer Plan für den Nahverkehr"
    assert item.original_lang == "de"
    assert item.status == ContentStatus.INGESTED == "INGESTED"
    assert item.published_at is not None
    assert unicodedata.is_normalized("NFC", item.clean_text)
    assert "  " not in item.clean_text and "NAVIGATION-BOILERPLATE" not in item.clean_text
    assert item.content_hash == content_hash(item.clean_text)

    [job] = jobs(db)
    assert job.status == "succeeded" and job.finished_at is not None
    assert (job.items_found, job.items_added) == (7, 1)
    assert "download https://news.example.de/geloescht" in job.error


def test_ingest_removes_website_text_before_counting_the_words(db):
    add_source(db, DE_FEED, "de")
    notice = "Automatisch erstellt mit KI. " + "Mehr dazu hier. " * 60
    result = ingest(db, FakeWeb().fetcher(), extract=lambda html, url: f"Das ist nur ein Teaser.\n{notice}")
    assert result.added == 0 and result.skipped["too_short"] >= 1


def test_rerun_skips_known_urls_and_records_a_new_job(db):
    add_source(db, DE_FEED, "de")
    ingest(db, FakeWeb().fetcher())
    web = FakeWeb()

    result = ingest(db, web.fetcher())

    assert result.added == 0
    assert result.skipped["duplicate_url"] == 1
    assert "https://news.example.de/nahverkehr" not in web.calls  # not downloaded again
    assert len(items(db)) == 1
    assert [j.items_added for j in jobs(db)] == [1, 0]


def test_unreachable_feed_is_retried_and_recorded_as_an_error(db):
    add_source(db, DE_FEED, "de")
    web = FakeWeb(script={DE_FEED: [httpx.ConnectError("down")] * 10})

    result = ingest(db, web.fetcher())

    assert web.calls[DE_FEED] == 4
    assert result.skipped == {"feed_error": 1}
    [job] = jobs(db)
    assert job.status == "succeeded" and "feed https://news.example.de/feed.xml" in job.error


def test_inactive_sources_are_ignored(db):
    source_id = add_source(db, DE_FEED, "de")
    with db.begin() as conn:
        conn.execute(update(sources).where(sources.c.id == source_id).values(active=False))
    web = FakeWeb()

    assert ingest(db, web.fetcher()).sources == 0
    assert web.calls == {}


def test_a_failing_entry_does_not_stop_the_run(db):
    add_source(db, DE_FEED, "de")

    def flaky_extract(html, url):
        if url.endswith("/kurz"):
            raise RuntimeError("parser crashed")
        return extract_text(html, url)

    result = ingest(db, FakeWeb().fetcher(), extract=flaky_extract)

    assert result.added == 1 and result.skipped["error"] == 1
    assert "parser crashed" in jobs(db)[0].error


def test_aborted_run_is_recorded_as_failed(db):
    add_source(db, DE_FEED, "de")

    class BrokenFetcher:
        def get(self, url):
            raise RuntimeError("out of memory")

    with pytest.raises(RuntimeError):
        ingest(db, BrokenFetcher())

    [job] = jobs(db)
    assert job.status == "failed" and job.finished_at is not None
    assert "out of memory" in job.error
