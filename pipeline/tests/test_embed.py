import json
import uuid

import pytest
from sqlalchemy import select, text

from pipeline.db import content_items, content_sentences
from pipeline.embed import (
    ProviderUnavailableError,
    CHUNK_METADATA_KEYS, MAX_CHUNK_CHARS, Sentence, chunk_sentences, embed, embed_in_batches, embed_with_retry,
    validate_vectors,
)

from conftest import add_source

DIMS = 1024


class FakeEmbedder:
    model = "fake/embedder"
    dimensions = DIMS

    def __init__(self, *sizes: int, fail_on: str | None = None):
        self.sizes = list(sizes) or [DIMS]
        self.fail_on = fail_on
        self.requests: list[list[str]] = []

    def embed_passages(self, texts):
        if self.fail_on and any(self.fail_on in t for t in texts):
            raise RuntimeError("provider down")
        size = self.sizes[min(len(self.requests), len(self.sizes) - 1)]
        self.requests.append(list(texts))
        return [[0.01 * (i + 1)] * size for i in range(len(texts))]


def sents(*lengths: int) -> list[Sentence]:
    return [Sentence(100 + i, chr(ord("a") + i) * n) for i, n in enumerate(lengths)]


# ------------------------------------------------------------------ chunking

def test_chunks_have_at_most_five_sentences_and_keep_order():
    chunks = chunk_sentences(sents(*[10] * 10))
    assert [c.text.count(" ") + 1 for c in chunks] == [5, 5]
    assert [c.position for c in chunks] == [0, 1]
    assert [c.first_sentence_id for c in chunks] == [100, 105]
    assert chunks[0].text.startswith("a" * 10 + " " + "b" * 10)


def test_chunks_stay_under_800_characters():
    chunks = chunk_sentences(sents(*[300] * 6))
    assert all(len(c.text) <= MAX_CHUNK_CHARS for c in chunks)
    assert [c.first_sentence_id for c in chunks] == [100, 102, 104]


def test_a_sentence_longer_than_the_limit_is_its_own_chunk():
    [chunk] = chunk_sentences(sents(900))
    assert len(chunk.text) == 900


def test_a_short_last_group_is_merged_or_rebalanced():
    assert [c.text.count(" ") + 1 for c in chunk_sentences(sents(*[10] * 7))] == [4, 3]   # 5+2 -> 4+3
    assert [c.text.count(" ") + 1 for c in chunk_sentences(sents(*[10] * 6))] == [3, 3]   # 5+1 -> 3+3
    assert [c.text.count(" ") + 1 for c in chunk_sentences(sents(*[10] * 4))] == [4]
    assert chunk_sentences([Sentence(1, "  ")]) == []


# ------------------------------------------------------------------ embedding

def test_validate_vectors():
    validate_vectors([[0.0] * 3], 1, 3)
    with pytest.raises(ValueError):
        validate_vectors([[0.0] * 2], 1, 3)
    with pytest.raises(ValueError):
        validate_vectors([], 1, 3)


def test_invalid_result_is_retried_once():
    embedder = FakeEmbedder(768, DIMS)
    assert len(embed_with_retry(embedder, ["x"])[0]) == DIMS
    assert len(embedder.requests) == 2
    with pytest.raises(ValueError):
        embed_with_retry(FakeEmbedder(768), ["x"])


def test_chunks_are_embedded_in_batches():
    embedder = FakeEmbedder()
    assert len(embed_in_batches(embedder, [f"t{i}" for i in range(5)], batch_size=2)) == 5
    assert [len(r) for r in embedder.requests] == [2, 2, 1]


# ------------------------------------------------------------------ storage

def make_enriched_item(db, sentences: list[str], url="https://news.example.fr/a", cefr="B1") -> int:
    with db.connect() as conn:
        source_id = conn.scalar(select(content_items.c.source_id).limit(1))
    source_id = source_id or add_source(db)
    with db.begin() as conn:
        item_id = conn.execute(content_items.insert().values(
            source_id=source_id, url=url, title="Titre", original_lang="fr", clean_text=" ".join(sentences),
            content_hash=url.ljust(64, "x")[-64:], cefr_estimate=cefr, status="ENRICHED",
        ).returning(content_items.c.id)).scalar_one()
        if sentences:
            conn.execute(content_sentences.insert(), [
                {"content_item_id": item_id, "position": i, "text": s, "char_start": 0, "char_end": len(s)}
                for i, s in enumerate(sentences)
            ])
    return item_id


def sentence_ids(db, item_id):
    with db.connect() as conn:
        return conn.scalars(select(content_sentences.c.id).where(content_sentences.c.content_item_id == item_id)
                            .order_by(content_sentences.c.position)).all()


def vector_rows(db):
    with db.connect() as conn:
        return conn.execute(text(
            "SELECT id, content, metadata, vector_dims(embedding) AS dims FROM vector_store "
            "ORDER BY (metadata->>'content_item_id')::bigint, (metadata->>'position')::int")).all()


def status(db, item_id):
    with db.connect() as conn:
        return conn.scalar(select(content_items.c.status).where(content_items.c.id == item_id))


SEVEN = [f"Phrase numéro {i}." for i in range(1, 8)]


def test_embed_writes_chunks_in_the_pgvectorstore_layout_and_sets_ready(db):
    item_id = make_enriched_item(db, SEVEN)
    ids = sentence_ids(db, item_id)

    assert embed(db, FakeEmbedder(), batch_size=10) == (1, 0)

    rows = vector_rows(db)
    assert [r.content for r in rows] == [" ".join(SEVEN[:4]), " ".join(SEVEN[4:])]
    assert all(isinstance(r.id, uuid.UUID) and r.dims == DIMS for r in rows)
    metas = [r.metadata if isinstance(r.metadata, dict) else json.loads(r.metadata) for r in rows]
    assert metas == [
        {"content_item_id": item_id, "lang": "fr", "cefr": "B1", "position": 0,
         "first_sentence_id": ids[0], "embedding_model": "fake/embedder"},
        {"content_item_id": item_id, "lang": "fr", "cefr": "B1", "position": 1,
         "first_sentence_id": ids[4], "embedding_model": "fake/embedder"},
    ]
    assert all(tuple(m) == CHUNK_METADATA_KEYS for m in metas)
    assert status(db, item_id) == "READY"
    assert embed(db, FakeEmbedder(), batch_size=10) == (0, 0)


def test_reembedding_replaces_old_chunks(db):
    item_id = make_enriched_item(db, SEVEN)
    embed(db, FakeEmbedder(), batch_size=10)
    old_ids = {r.id for r in vector_rows(db)}
    with db.begin() as conn:
        conn.execute(content_items.update().where(content_items.c.id == item_id).values(status="ENRICHED"))

    embed(db, FakeEmbedder(), batch_size=10)

    rows = vector_rows(db)
    assert len(rows) == 2 and not old_ids & {r.id for r in rows}


def test_one_failing_article_does_not_stop_the_batch(db):
    bad = make_enriched_item(db, ["KAPUTT.", *SEVEN[:3]])
    good = make_enriched_item(db, SEVEN, url="https://news.example.fr/b")

    assert embed(db, FakeEmbedder(fail_on="KAPUTT"), batch_size=10) == (1, 1)

    assert (status(db, bad), status(db, good)) == ("FAILED", "READY")
    assert {json.loads(r.metadata)["content_item_id"] if isinstance(r.metadata, str)
            else r.metadata["content_item_id"] for r in vector_rows(db)} == {good}


def test_wrong_dimensions_twice_mark_the_article_failed(db):
    item_id = make_enriched_item(db, SEVEN)

    assert embed(db, FakeEmbedder(768), batch_size=10) == (0, 1)

    assert status(db, item_id) == "FAILED"
    assert vector_rows(db) == []


def test_article_without_sentences_fails(db):
    item_id = make_enriched_item(db, [])
    assert embed(db, FakeEmbedder(), batch_size=10) == (0, 1)
    assert status(db, item_id) == "FAILED"


class DownEmbedder(FakeEmbedder):
    def embed_passages(self, texts):
        raise ConnectionError("DEGRADED function cannot be invoked")


def test_an_outage_stops_the_stage_and_keeps_articles_queued(db):
    items = [make_enriched_item(db, SEVEN), make_enriched_item(db, SEVEN, url="https://news.example.fr/b")]

    with pytest.raises(ProviderUnavailableError):
        embed(db, DownEmbedder(), batch_size=10)
    assert [status(db, i) for i in items] == ["ENRICHED", "ENRICHED"]

    assert embed(db, FakeEmbedder(), batch_size=10) == (2, 0)  # the next run finishes them
