"""Test database: a fresh database in the docker-compose Postgres, built from the backend's
Flyway migrations (the single source of truth for the schema)."""

import os
import re
from pathlib import Path

import psycopg
import pytest
from sqlalchemy import text

from pipeline.db import EXPECTED_TABLES, make_engine

ADMIN_URL = os.environ.get("TEST_ADMIN_DSN", "postgresql://linguist:linguist@localhost:5433/postgres")
TEST_DB = "linguist_pipeline_test"
EMPTY_DB = "linguist_pipeline_empty"
MIGRATIONS = Path(__file__).resolve().parents[2] / "backend/src/main/resources/db/migration"


def _migration_files() -> list[Path]:
    def version(path: Path) -> tuple[int, ...]:
        return tuple(int(p) for p in re.match(r"V([\d_]+)__", path.name).group(1).split("_"))
    return sorted(MIGRATIONS.glob("V*__*.sql"), key=version)


@pytest.fixture(scope="session")
def engine():
    try:
        admin = psycopg.connect(ADMIN_URL, autocommit=True, connect_timeout=3)
    except psycopg.OperationalError as exc:
        raise RuntimeError(
            "DB tests need the database: run `docker compose up -d db` from the repo root"
        ) from exc
    with admin:
        for name in (TEST_DB, EMPTY_DB):
            admin.execute(f"DROP DATABASE IF EXISTS {name} WITH (FORCE)")
            admin.execute(f"CREATE DATABASE {name}")

    test_dsn = ADMIN_URL.rsplit("/", 1)[0] + f"/{TEST_DB}"
    with psycopg.connect(test_dsn, autocommit=True) as conn:
        for migration in _migration_files():
            conn.execute(migration.read_text())

    eng = make_engine(test_dsn.replace("postgresql://", "postgresql+psycopg://", 1))
    yield eng
    eng.dispose()


@pytest.fixture(scope="session")
def empty_engine(engine):
    """A database with no tables, as if the backend had never run."""
    eng = make_engine(ADMIN_URL.rsplit("/", 1)[0].replace("postgresql://", "postgresql+psycopg://", 1)
                      + f"/{EMPTY_DB}")
    yield eng
    eng.dispose()


@pytest.fixture
def db(engine):
    """Empty tables for each test."""
    with engine.begin() as conn:
        conn.execute(text(f"TRUNCATE {', '.join(sorted(EXPECTED_TABLES))} RESTART IDENTITY CASCADE"))
    return engine


def add_source(engine, url="https://news.example.fr/rss", lang="fr") -> int:
    from pipeline.db import sources
    with engine.begin() as conn:
        return conn.execute(sources.insert().values(name="Test", feed_url=url, lang=lang, active=True)
                            .returning(sources.c.id)).scalar_one()
