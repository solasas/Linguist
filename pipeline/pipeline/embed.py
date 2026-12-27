"""Stage 3: content_items with status ENRICHED -> sentence chunks embedded into vector_store -> READY.

Chunks are 3-5 consecutive sentences of at most MAX_CHUNK_CHARS (one long sentence stays whole). They are
embedded in batches with the provider's SDK, using EMBEDDING_MODEL / EMBEDDING_DIMENSIONS (the same
variables the backend's Spring AI config reads), and stored in the Spring AI PgVectorStore layout:
id = new uuid, content = chunk text, metadata = CHUNK_METADATA_KEYS, embedding = the vector.

Each article is stored in its own transaction; reruns replace the article's earlier chunks. When the provider
itself is down the stage stops and the articles stay ENRICHED for the next run (the feed shows them meanwhile).
"""

import json
import logging
import uuid
from collections.abc import Sequence
from dataclasses import dataclass
from typing import Protocol

from openai import OpenAI
from sqlalchemy import select, text, update
from sqlalchemy.engine import Engine

from .db import ContentStatus, content_items, content_sentences

log = logging.getLogger(__name__)

MIN_CHUNK_SENTENCES = 3
MAX_CHUNK_SENTENCES = 5
MAX_CHUNK_CHARS = 800

# Read by the backend's com.linguist.ai.SearchService (filters on lang and cefr).
CHUNK_METADATA_KEYS = ("content_item_id", "lang", "cefr", "position", "first_sentence_id", "embedding_model")


class Embedder(Protocol):
    model: str
    dimensions: int

    def embed_passages(self, texts: Sequence[str]) -> list[list[float]]: ...


class NvidiaEmbedder:
    """NVIDIA's OpenAI-compatible embeddings API (openai SDK). Retrieval models need input_type:
    'passage' here, 'query' in the backend."""

    def __init__(self, api_key: str, base_url: str, model: str, dimensions: int):
        if not api_key:
            raise ValueError("NVIDIA_API_KEY is not set (environment or pipeline/.env)")
        self._client = OpenAI(api_key=api_key, base_url=base_url)
        self.model = model
        self.dimensions = dimensions

    def embed_passages(self, texts: Sequence[str]) -> list[list[float]]:
        response = self._client.embeddings.create(
            model=self.model, input=list(texts), encoding_format="float", dimensions=self.dimensions,
            extra_body={"input_type": "passage", "truncate": "END"},
        )
        return [item.embedding for item in sorted(response.data, key=lambda d: d.index)]


# ------------------------------------------------------------------ chunking (plain code)

@dataclass(frozen=True)
class Sentence:
    id: int
    text: str


@dataclass(frozen=True)
class Chunk:
    position: int          # 0-based order within the article
    first_sentence_id: int
    text: str


def chunk_sentences(sentences: Sequence[Sentence], *, min_sentences: int = MIN_CHUNK_SENTENCES,
                    max_sentences: int = MAX_CHUNK_SENTENCES, max_chars: int = MAX_CHUNK_CHARS) -> list[Chunk]:
    """Group consecutive sentences into chunks of min..max sentences and at most max_chars.

    The character limit wins over the minimum: a chunk closes early when the next sentence would not
    fit, and a sentence longer than max_chars becomes a chunk on its own. A short last group is merged
    into the previous chunk when the result still fits both limits.
    """
    groups: list[list[Sentence]] = []
    current: list[Sentence] = []
    for sentence in (s for s in sentences if s.text.strip()):
        if current and (len(current) == max_sentences or _length(current + [sentence]) > max_chars):
            groups.append(current)
            current = []
        current.append(sentence)
    if current:
        groups.append(current)

    if len(groups) > 1 and len(groups[-1]) < min_sentences:
        merged = groups[-2] + groups[-1]
        if len(merged) <= max_sentences and _length(merged) <= max_chars:
            groups[-2:] = [merged]
        else:  # too big to merge: move sentences from the previous chunk (e.g. 5 + 1 -> 3 + 3)
            prev, last = groups[-2], groups[-1]
            while (len(last) < min_sentences and len(prev) > min_sentences
                   and _length(prev[-1:] + last) <= max_chars):
                last.insert(0, prev.pop())

    return [Chunk(i, g[0].id, " ".join(s.text.strip() for s in g)) for i, g in enumerate(groups)]


def _length(group: list[Sentence]) -> int:
    return sum(len(s.text.strip()) for s in group) + len(group) - 1


# ------------------------------------------------------------------ embedding

def validate_vectors(vectors: list[list[float]], expected_count: int, dimensions: int) -> None:
    if len(vectors) != expected_count:
        raise ValueError(f"expected {expected_count} embeddings, got {len(vectors)}")
    for vector in vectors:
        if len(vector) != dimensions:
            raise ValueError(f"expected {dimensions} dimensions, got {len(vector)}")


def embed_with_retry(embedder: Embedder, texts: list[str]) -> list[list[float]]:
    """Validate the provider's result and retry once if it is invalid."""
    vectors = embedder.embed_passages(texts)
    try:
        validate_vectors(vectors, len(texts), embedder.dimensions)
    except ValueError:
        vectors = embedder.embed_passages(texts)
        validate_vectors(vectors, len(texts), embedder.dimensions)
    return vectors


def embed_in_batches(embedder: Embedder, texts: list[str], batch_size: int) -> list[list[float]]:
    vectors: list[list[float]] = []
    for start in range(0, len(texts), batch_size):
        vectors.extend(embed_with_retry(embedder, texts[start:start + batch_size]))
    return vectors


def _vector_literal(vector: list[float]) -> str:
    return "[" + ",".join(repr(float(x)) for x in vector) + "]"


class ProviderUnavailableError(Exception):
    """The embedding provider answers nothing at all, not just this article."""


def _provider_works(embedder: Embedder) -> bool:
    """A one-word request tells an outage from an article the provider rejects."""
    try:
        embedder.embed_passages(["ok"])
        return True
    except Exception:
        return False


INSERT_CHUNK = text(
    "INSERT INTO vector_store (id, content, metadata, embedding) "
    "VALUES (:id, :content, CAST(:metadata AS json), CAST(:embedding AS vector))"
)
DELETE_CHUNKS = text("DELETE FROM vector_store WHERE (metadata->>'content_item_id')::bigint = :id")


def embed(engine: Engine, embedder: Embedder, *, batch_size: int, embedding_batch_size: int = 32) -> tuple[int, int]:
    """Embed up to batch_size ENRICHED articles. Returns (ready, failed).

    Raises ProviderUnavailableError, leaving the rest ENRICHED, when the provider is down."""
    with engine.connect() as conn:
        items = conn.execute(
            select(content_items.c.id, content_items.c.original_lang, content_items.c.cefr_estimate)
            .where(content_items.c.status == ContentStatus.ENRICHED).order_by(content_items.c.id).limit(batch_size)
        ).all()

    ready = failed = 0
    for item in items:
        try:
            with engine.connect() as conn:
                sentences = [Sentence(row.id, row.text) for row in conn.execute(
                    select(content_sentences.c.id, content_sentences.c.text)
                    .where(content_sentences.c.content_item_id == item.id).order_by(content_sentences.c.position)
                )]
            chunks = chunk_sentences(sentences)
            if not chunks:
                raise ValueError("article has no sentences")
            vectors = embed_in_batches(embedder, [c.text for c in chunks], embedding_batch_size)

            with engine.begin() as conn:
                conn.execute(DELETE_CHUNKS, {"id": item.id})
                conn.execute(INSERT_CHUNK, [
                    {"id": uuid.uuid4(), "content": chunk.text, "embedding": _vector_literal(vector),
                     "metadata": json.dumps({
                         "content_item_id": item.id, "lang": item.original_lang, "cefr": item.cefr_estimate,
                         "position": chunk.position, "first_sentence_id": chunk.first_sentence_id,
                         "embedding_model": embedder.model,
                     })}
                    for chunk, vector in zip(chunks, vectors)
                ])
                conn.execute(update(content_items).where(content_items.c.id == item.id)
                             .values(status=ContentStatus.READY))
            ready += 1
        except Exception as exc:  # one bad article must not stop the batch
            if not isinstance(exc, ValueError) and not _provider_works(embedder):
                raise ProviderUnavailableError(str(exc)) from exc
            log.exception("Embed failed for content item %s", item.id)
            with engine.begin() as conn:
                conn.execute(update(content_items).where(content_items.c.id == item.id)
                             .values(status=ContentStatus.FAILED))
            failed += 1
    return ready, failed
