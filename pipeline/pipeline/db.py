"""SQLAlchemy engine and table definitions mirroring the Flyway schema
(backend/src/main/resources/db/migration). There is deliberately no create_all():
the backend's Flyway migrations own the schema.
"""

from enum import StrEnum

from sqlalchemy import (
    BigInteger, Boolean, Column, DateTime, Float, ForeignKey, Integer, MetaData, String, Table, Text,
    create_engine, inspect, text,
)
from sqlalchemy.dialects.postgresql import JSON, JSONB, UUID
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
    Column("gender", String(9)),  # nouns only, see genders.py; NULL = unknown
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

# Trained by taps.py, read by the backend's TapPredictor.
tap_models = Table(
    "tap_models", metadata,
    Column("id", BigInteger, primary_key=True),
    Column("trained_at", DateTime(timezone=True)),
    Column("base_rate", Float, nullable=False),
    Column("threshold", Float, nullable=False),
    Column("weights", JSONB, nullable=False),
    Column("metrics", JSONB, nullable=False),
    Column("active", Boolean, nullable=False),
)

# Only the train-taps command needs these; ingest, enrich and embed also run against an older schema.
TAP_TABLES = frozenset({"sentences_seen", "word_taps", "tap_models"})

# Every table the Flyway schema creates (including ones only the backend writes).
EXPECTED_TABLES = frozenset({
    "users", "learner_profiles", "learner_languages", "sources", "content_items", "content_sentences",
    "vocabulary_items", "content_vocabulary", "vocabulary_progress", "ingestion_jobs", "vector_store",
})


class SchemaNotReadyError(RuntimeError):
    pass


def make_engine(database_url: str) -> Engine:
    return create_engine(database_url, pool_pre_ping=True)


def missing_tables(engine: Engine, extra: frozenset[str] = frozenset()) -> set[str]:
    return set(EXPECTED_TABLES | extra) - set(inspect(engine).get_table_names())


def missing_columns(engine: Engine) -> set[str]:
    """Columns the pipeline uses that an older schema does not have yet (missing tables are not listed)."""
    with engine.connect() as conn:
        rows = conn.execute(text("SELECT table_name, column_name FROM information_schema.columns "
                                 "WHERE table_schema = current_schema()")).all()
    found = {(row.table_name, row.column_name) for row in rows}
    tables = {table for table, _ in found}
    return {f"{table.name}.{column.name}" for table in metadata.sorted_tables if table.name in tables
            for column in table.columns if (table.name, column.name) not in found}


def check_schema(engine: Engine, extra: frozenset[str] = frozenset()) -> None:
    """Fail fast, with instructions, when the backend has not created the schema yet."""
    missing = missing_tables(engine, extra)
    if missing:
        raise SchemaNotReadyError(
            f"Database is missing tables: {', '.join(sorted(missing))}. "
            "The backend's Flyway migrations create them: start the database "
            "(`docker compose up -d db`) and run the backend once (`cd backend && mvn spring-boot:run`)."
        )
    if outdated := missing_columns(engine):
        raise SchemaNotReadyError(
            f"Database is missing columns: {', '.join(sorted(outdated))}. Restart the backend: its Flyway migrations "
            "add them (`cd backend && mvn spring-boot:run`)."
        )
