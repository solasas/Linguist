"""Settings from environment variables or pipeline/.env (see .env.example). Secrets have no defaults."""

from pathlib import Path

from pydantic import Field, field_validator
from pydantic_settings import BaseSettings, SettingsConfigDict

PIPELINE_DIR = Path(__file__).resolve().parents[1]

# Upper bounds of difficulty_score for A1, A2, B1, B2 and C1 (anything higher is C2).
DEFAULT_CEFR_THRESHOLDS = (0.20, 0.35, 0.50, 0.65, 0.80)


class Settings(BaseSettings):
    model_config = SettingsConfigDict(env_file=PIPELINE_DIR / ".env", extra="ignore")

    # e.g. postgresql+psycopg://linguist:<password>@localhost:5433/linguist
    database_url: str

    # Embeddings. EMBEDDING_MODEL / EMBEDDING_DIMENSIONS are the same variables the backend reads
    # (application.properties); tests/test_config.py fails if the defaults differ.
    nvidia_api_key: str = ""  # only needed by the embed stage
    nvidia_base_url: str = "https://integrate.api.nvidia.com/v1"
    embedding_model: str = "nvidia/nemotron-3.5-embed-1b"
    embedding_dimensions: int = 1024  # fixed by vector_store VECTOR(1024)
    embedding_batch_size: int = Field(default=32, ge=1)  # chunks per embeddings request

    # Sources (RSS feeds) live in the `sources` table, seeded by the backend's Flyway V2 migration.
    http_timeout_seconds: float = 15.0
    http_retries: int = Field(default=3, ge=0)
    min_article_words: int = Field(default=150, ge=1)
    max_entries_per_source: int = Field(default=50, ge=1)
    batch_size: int = Field(default=50, ge=1)

    # Enrich: difficulty_score -> CEFR. Env: CEFR_THRESHOLDS='[0.2, 0.35, 0.5, 0.65, 0.8]'
    cefr_thresholds: tuple[float, float, float, float, float] = DEFAULT_CEFR_THRESHOLDS

    @field_validator("cefr_thresholds")
    @classmethod
    def thresholds_ascend_within_0_and_1(cls, value: tuple[float, ...]) -> tuple[float, ...]:
        if not all(0 < a < b < 1 for a, b in zip(value, value[1:])):
            raise ValueError("cefr_thresholds must be strictly increasing values between 0 and 1")
        return value
