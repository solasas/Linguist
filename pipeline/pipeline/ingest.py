"""Stage 1: ingest news articles.

Reads active rows from `sources` (seeded by the backend's Flyway V2), fetches each RSS feed,
downloads the articles (httpx, 15 s timeout, 3 retries with exponential backoff via tenacity),
extracts the main text (trafilatura), normalizes it (Unicode NFC + whitespace), skips short texts,
duplicates (same URL or same SHA-256 of the normalized text) and texts not in the source's language
(lingua), and inserts the rest into `content_items` with status INGESTED.
Every run is recorded in `ingestion_jobs` with its counts and errors.
"""

import calendar
import hashlib
import html
import logging
import re
import unicodedata
from dataclasses import dataclass, field
from datetime import datetime, timezone
from functools import lru_cache
from typing import Callable

import feedparser
import httpx
import trafilatura
from lingua import Language, LanguageDetectorBuilder
from sqlalchemy import insert, select, update
from sqlalchemy.dialects.postgresql import insert as pg_insert
from sqlalchemy.engine import Engine
from tenacity import Retrying, retry_if_exception, stop_after_attempt, wait_exponential
from tenacity.wait import wait_base

from .db import ContentStatus, content_items, ingestion_jobs, sources

log = logging.getLogger(__name__)

USER_AGENT = "LinguistPipeline/0.1 (language-learning news reader)"
TIMEOUT_SECONDS = 15.0
RETRIES = 3                      # retries after the first attempt
MIN_WORDS = 150
MAX_ERRORS_STORED = 50

# BCP 47 tag -> lingua language. Detection is limited to these.
DETECTABLE = {"de": Language.GERMAN, "fr": Language.FRENCH, "en": Language.ENGLISH,
              "hi": Language.HINDI}


# ------------------------------------------------------------------ text helpers

@lru_cache(maxsize=1)
def detector():
    """Built once per process: building a lingua detector is expensive."""
    return LanguageDetectorBuilder.from_languages(*DETECTABLE.values()).build()


def detect_language(text: str) -> str | None:
    """BCP 47 tag of the text's language, or None if it is none of DETECTABLE."""
    language = detector().detect_language_of(text[:5000])
    if language is None:
        return None
    return next((tag for tag, lang in DETECTABLE.items() if lang == language), None)


def extract_text(html: str, url: str) -> str | None:
    return trafilatura.extract(html, url=url, include_comments=False, include_tables=False, favor_precision=True)


_HORIZONTAL_SPACE = re.compile(r"[^\S\n]+")  # any whitespace except newline, incl. NBSP and thin spaces


def normalize_text(text: str) -> str:
    """Unicode NFC; one space between words; one blank line between paragraphs."""
    text = unicodedata.normalize("NFC", text).replace("\r\n", "\n").replace("\r", "\n")
    lines = (_HORIZONTAL_SPACE.sub(" ", line).strip() for line in text.split("\n"))
    return "\n\n".join(line for line in lines if line)


def clean_title(title: str) -> str:
    """Some feeds escape titles twice, leaving &#039; or &amp; after parsing."""
    return normalize_text(html.unescape(title))


def word_count(text: str) -> int:
    return len(text.split())


def content_hash(normalized_text: str) -> str:
    return hashlib.sha256(normalized_text.encode("utf-8")).hexdigest()


def _published_at(entry) -> datetime | None:
    parsed = entry.get("published_parsed") or entry.get("updated_parsed")
    return datetime.fromtimestamp(calendar.timegm(parsed), tz=timezone.utc) if parsed else None


# ------------------------------------------------------------------ HTTP with retries

def is_retryable(exc: BaseException) -> bool:
    """Network problems, timeouts, 429 and 5xx are worth retrying; other 4xx are not."""
    if isinstance(exc, httpx.HTTPStatusError):
        return exc.response.status_code == 429 or exc.response.status_code >= 500
    return isinstance(exc, httpx.TransportError)


class Fetcher:
    def __init__(self, client: httpx.Client, retries: int = RETRIES,
                 wait: wait_base = wait_exponential(multiplier=1, min=1, max=10)):
        self.client = client
        self.retries = retries
        self.wait = wait

    def get(self, url: str) -> httpx.Response:
        for attempt in Retrying(retry=retry_if_exception(is_retryable), stop=stop_after_attempt(self.retries + 1),
                                wait=self.wait, reraise=True):
            with attempt:
                response = self.client.get(url)
                response.raise_for_status()
        return response


def make_http_client(timeout_seconds: float = TIMEOUT_SECONDS) -> httpx.Client:
    return httpx.Client(timeout=timeout_seconds, follow_redirects=True, headers={"User-Agent": USER_AGENT})


# ------------------------------------------------------------------ ingest

@dataclass
class IngestResult:
    job_id: int
    sources: int = 0
    found: int = 0
    added: int = 0
    skipped: dict[str, int] = field(default_factory=dict)
    errors: list[str] = field(default_factory=list)

    def skip(self, reason: str) -> None:
        self.skipped[reason] = self.skipped.get(reason, 0) + 1


def ingest(
    engine: Engine,
    fetcher: Fetcher,
    *,
    min_words: int = MIN_WORDS,
    max_entries_per_source: int = 50,
    extract: Callable[[str, str], str | None] = extract_text,
    detect: Callable[[str], str | None] = detect_language,
) -> IngestResult:
    with engine.begin() as conn:
        job_id = conn.execute(insert(ingestion_jobs).values(status="running", items_found=0, items_added=0)
                              .returning(ingestion_jobs.c.id)).scalar_one()
    result = IngestResult(job_id=job_id)
    status = "failed"
    try:
        with engine.connect() as conn:
            active = conn.execute(select(sources.c.id, sources.c.feed_url, sources.c.lang)
                                  .where(sources.c.active.is_(True)).order_by(sources.c.id)).all()
        for source in active:
            result.sources += 1
            try:
                feed = feedparser.parse(fetcher.get(source.feed_url).content)
            except httpx.HTTPError as exc:
                result.errors.append(f"feed {source.feed_url}: {exc}")
                result.skip("feed_error")
                continue
            for entry in feed.entries[:max_entries_per_source]:
                result.found += 1
                try:
                    _ingest_entry(engine, fetcher, entry, source, min_words, extract, detect, result)
                except Exception as exc:  # one bad entry must not stop the run
                    log.exception("Entry %s failed", entry.get("link"))
                    result.errors.append(f"entry {entry.get('link')}: {type(exc).__name__}: {exc}")
                    result.skip("error")
        status = "succeeded"
        return result
    except Exception as exc:
        result.errors.append(f"run aborted: {type(exc).__name__}: {exc}")
        raise
    finally:
        with engine.begin() as conn:
            conn.execute(update(ingestion_jobs).where(ingestion_jobs.c.id == job_id).values(
                finished_at=datetime.now(timezone.utc), status=status,
                items_found=result.found, items_added=result.added,
                error="\n".join(result.errors[:MAX_ERRORS_STORED]) or None,
            ))


def _ingest_entry(engine, fetcher, entry, source, min_words, extract, detect, result: IngestResult) -> None:
    url = entry.get("link")
    title = clean_title(entry.get("title") or "")
    if not url or not title:
        result.skip("missing_link_or_title")
        return
    with engine.connect() as conn:
        if conn.scalar(select(content_items.c.id).where(content_items.c.url == url)) is not None:
            result.skip("duplicate_url")
            return

    try:
        page = fetcher.get(url)
    except httpx.HTTPError as exc:
        result.errors.append(f"download {url}: {exc}")
        result.skip("download_error")
        return

    raw = extract(page.text, url)
    if not raw:
        result.skip("no_text")
        return
    text = normalize_text(raw)
    if word_count(text) < min_words:
        result.skip("too_short")
        return
    if detect(text) != source.lang:
        result.skip("wrong_language")
        return
    digest = content_hash(text)
    with engine.connect() as conn:
        if conn.scalar(select(content_items.c.id).where(content_items.c.content_hash == digest)) is not None:
            result.skip("duplicate_hash")
            return

    with engine.begin() as conn:
        inserted = conn.execute(
            pg_insert(content_items).values(
                source_id=source.id, url=url, title=title, original_lang=source.lang,
                published_at=_published_at(entry), clean_text=text, content_hash=digest,
                status=ContentStatus.INGESTED,
            ).on_conflict_do_nothing().returning(content_items.c.id)
        ).scalar()
    if inserted is None:  # inserted concurrently by another run
        result.skip("duplicate_hash")
    else:
        result.added += 1
