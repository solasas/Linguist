"""SQLAlchemy engine and table definitions mirroring the Flyway schema
(backend/src/main/resources/db/migration). There is deliberately no create_all():
the backend's Flyway migrations own the schema.
"""

from enum import StrEnum

from sqlalchemy import (
    BigInteger, Boolean, Column, DateTime, Float, ForeignKey, Integer, MetaData, String, Table, Text,
    create_engine, inspect,
)
from sqlalchemy.dialects.postgresql import JSON, UUID
from sqlalchemy.engine import Engine

metadata = MetaData()


class ContentStatus(StrEnum):
    """Same values as the backend's com.linguist.content.ContentStatus."""
    INGESTED = "INGESTED"
    ENRICHED = "ENRICHED"
    READY = "READY"
    FAILED = "FAILED"


sources = Table(
    "sources", metadata,
    Column("id", BigInteger, primary_key=True),
    Column("name", Text, nullable=False),
    Column("feed_url", Text, nullable=False, unique=True),
    Column("lang", String(35), nullable=False),
    Column("active", Boolean, nullable=False),
)

content_items = Table(
    "content_items", metadata,
    Column("id", BigInteger, primary_key=True),
    Column("source_id", BigInteger, ForeignKey("sources.id"), nullable=False),
    Column("url", Text, nullable=False, unique=True),
    Column("title", Text, nullable=False),
    Column("original_lang", String(35), nullable=False),
    Column("published_at", DateTime(timezone=True)),
    Column("clean_text", Text, nullable=False),
    Column("content_hash", String(64), nullable=False, unique=True),
    Column("difficulty_score", Float),
    Column("cefr_estimate", String(2)),
    Column("status", String(16), nullable=False),
    Column("created_at", DateTime(timezone=True)),
)

content_sentences = Table(
    "content_sentences", metadata,
    Column("id", BigInteger, primary_key=True),
    Column("content_item_id", BigInteger, ForeignKey("content_items.id", ondelete="CASCADE"), nullable=False),
    Column("position", Integer, nullable=False),
    Column("text", Text, nullable=False),
    Column("char_start", Integer, nullable=False),
    Column("char_end", Integer, nullable=False),
)

vocabulary_items = Table(
    "vocabulary_items", metadata,
    Column("id", BigInteger, primary_key=True),
    Column("lang", String(35), nullable=False),
    Column("lemma", Text, nullable=False),
    Column("pos", String(8), nullable=False),
    Column("frequency_rank", Integer),
)

content_vocabulary = Table(
    "content_vocabulary", metadata,
    Column("id", BigInteger, primary_key=True),
    Column("content_item_id", BigInteger, ForeignKey("content_items.id", ondelete="CASCADE"), nullable=False),
    Column("vocabulary_item_id", BigInteger, ForeignKey("vocabulary_items.id"), nullable=False),
    Column("sentence_id", BigInteger, ForeignKey("content_sentences.id", ondelete="CASCADE"), nullable=False),
    Column("surface_form", Text, nullable=False),
    Column("char_start", Integer, nullable=False),
    Column("char_end", Integer, nullable=False),
)

ingestion_jobs = Table(
    "ingestion_jobs", metadata,
    Column("id", BigInteger, primary_key=True),
    Column("started_at", DateTime(timezone=True)),
    Column("finished_at", DateTime(timezone=True)),
    Column("status", String(16), nullable=False),
    Column("items_found", Integer, nullable=False),
    Column("items_added", Integer, nullable=False),
    Column("error", Text),
)

# Spring AI PgVectorStore layout. The embedding column is written with CAST(... AS vector) in embed.py.
vector_store = Table(
    "vector_store", metadata,
    Column("id", UUID(as_uuid=True), primary_key=True),
    Column("content", Text),
    Column("metadata", JSON),
)

# Every table the Flyway schema creates (including ones only the backend writes).
EXPECTED_TABLES = frozenset({
    "users", "learner_profiles", "learner_languages", "sources", "content_items", "content_sentences",
    "vocabulary_items", "content_vocabulary", "vocabulary_progress", "ingestion_jobs", "vector_store",
})


class SchemaNotReadyError(RuntimeError):
    pass


def make_engine(database_url: str) -> Engine:
    return create_engine(database_url, pool_pre_ping=True)


def missing_tables(engine: Engine) -> set[str]:
    return set(EXPECTED_TABLES) - set(inspect(engine).get_table_names())


def check_schema(engine: Engine) -> None:
    """Fail fast, with instructions, when the backend has not created the schema yet."""
    missing = missing_tables(engine)
    if missing:
        raise SchemaNotReadyError(
            f"Database is missing tables: {', '.join(sorted(missing))}. "
            "The backend's Flyway migrations create them: start the database "
            "(`docker compose up -d db`) and run the backend once (`cd backend && mvn spring-boot:run`)."
        )
