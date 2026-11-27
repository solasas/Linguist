"""The pipeline and the backend must embed with the same model and dimensions."""

import re
from pathlib import Path

from sqlalchemy import text

from pipeline.config import Settings

BACKEND_PROPERTIES = Path(__file__).resolve().parents[2] / "backend/src/main/resources/application.properties"


def backend_property(key: str) -> str:
    match = re.search(rf"^{re.escape(key)}=(.+)$", BACKEND_PROPERTIES.read_text(), re.MULTILINE)
    assert match, f"{key} missing in {BACKEND_PROPERTIES}"
    return match.group(1).strip()


def env_default(value: str, variable: str) -> str:
    """'${EMBEDDING_MODEL:nvidia/x}' -> 'nvidia/x'; the backend must read the same variable."""
    match = re.fullmatch(rf"\$\{{{variable}:(.+)\}}", value)
    assert match, f"expected ${{{variable}:<default>}}, got {value!r}"
    return match.group(1)


def test_backend_reads_the_same_embedding_variables_with_the_same_defaults():
    defaults = Settings.model_fields
    model = env_default(backend_property("spring.ai.openai.embedding.options.model"), "EMBEDDING_MODEL")
    assert model == defaults["embedding_model"].default
    for key in ("linguist.ai.embedding-dimensions", "spring.ai.vectorstore.pgvector.dimensions"):
        assert int(env_default(backend_property(key), "EMBEDDING_DIMENSIONS")) == defaults["embedding_dimensions"].default


def test_embedding_dimensions_match_the_vector_store_column(engine):
    with engine.connect() as conn:
        column = conn.scalar(text(
            "SELECT format_type(atttypid, atttypmod) FROM pg_attribute "
            "WHERE attrelid = 'vector_store'::regclass AND attname = 'embedding'"))
    assert column == f"vector({Settings.model_fields['embedding_dimensions'].default})"
