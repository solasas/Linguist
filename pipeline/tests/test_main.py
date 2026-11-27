import pytest

from pipeline import main
from pipeline.config import Settings
from pipeline.db import SchemaNotReadyError


def test_drain_runs_until_a_batch_is_empty():
    batches = iter([(50, 0), (10, 2), (0, 0), (99, 99)])
    assert main.drain(lambda: next(batches)) == (60, 2)


def test_unknown_stage_is_rejected():
    with pytest.raises(SystemExit):
        main.main(["run", "translate"])


SETTINGS = Settings(database_url="unused")


def test_run_refuses_to_start_without_schema(empty_engine):
    with pytest.raises(SchemaNotReadyError):
        main.run(["enrich"], SETTINGS, empty_engine)


def test_enrich_failures_give_exit_code_1(db, monkeypatch):
    monkeypatch.setattr(main, "enrich", lambda engine, batch_size, thresholds: next(iter_batches))
    iter_batches = iter([(3, 1), (0, 0)])
    assert main.run(["enrich"], SETTINGS, db) == 1


def test_clean_run_gives_exit_code_0(db):
    assert main.run(["enrich"], SETTINGS, db) == 0


def test_stages_run_in_order_ingest_enrich_embed(db, monkeypatch):
    calls = []

    class Result:
        job_id = sources = found = added = 0
        skipped: dict = {}
        errors: list = []

    monkeypatch.setattr(main, "ingest", lambda *a, **k: calls.append("ingest") or Result())
    monkeypatch.setattr(main, "enrich", lambda *a, **k: calls.append("enrich") or (0, 0))
    monkeypatch.setattr(main, "embed", lambda *a, **k: calls.append("embed") or (0, 0))

    assert main.run(["embed", "ingest", "enrich"], SETTINGS, db, embedder=object()) == 0
    assert calls == ["ingest", "enrich", "embed"]


def test_embed_failures_give_exit_code_1(db, monkeypatch):
    batches = iter([(2, 1), (0, 0)])
    monkeypatch.setattr(main, "embed", lambda *a, **k: next(batches))
    assert main.run(["embed"], SETTINGS, db, embedder=object()) == 1


def test_a_crash_gives_exit_code_1(monkeypatch):
    monkeypatch.setattr(main, "run", lambda *a, **k: (_ for _ in ()).throw(RuntimeError("db down")))
    monkeypatch.setenv("DATABASE_URL", "postgresql+psycopg://x@localhost/x")
    assert main.main(["run"]) == 1
