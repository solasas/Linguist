"""The pipeline never creates tables, so it must fail clearly when the backend hasn't run Flyway yet."""

import pytest
from pydantic import ValidationError

from pipeline.config import Settings
from pipeline.db import EXPECTED_TABLES, SchemaNotReadyError, check_schema, make_engine, missing_tables


def test_schema_built_from_flyway_has_every_expected_table(engine):
    assert missing_tables(engine) == set()
    check_schema(engine)


def test_missing_tables_raise_a_clear_error(empty_engine):
    with pytest.raises(SchemaNotReadyError) as exc:
        check_schema(empty_engine)
    message = str(exc.value)
    assert all(table in message for table in EXPECTED_TABLES)
    assert "run the backend once" in message


def test_configured_database_is_ready():
    """Checks the database in DATABASE_URL / pipeline/.env, i.e. the one `linguist-pipeline run` will use."""
    try:
        settings = Settings()
    except ValidationError:
        pytest.fail("DATABASE_URL is not set: copy pipeline/.env.example to pipeline/.env")
    try:
        check_schema(make_engine(settings.database_url))
    except SchemaNotReadyError as exc:
        pytest.fail(str(exc))
