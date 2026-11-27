# syntax=docker/dockerfile:1
# The content pipeline as a scheduled job (ingest -> enrich -> embed, then exit).
#   docker build -t linguist-pipeline pipeline
#   docker run --env-file pipeline/.env linguist-pipeline            (variables: see DEPLOY.md)
FROM python:3.12-slim
COPY --from=ghcr.io/astral-sh/uv:0.13.7 /uv /usr/local/bin/uv

ENV UV_COMPILE_BYTECODE=1 \
    UV_LINK_MODE=copy \
    UV_NO_CACHE=1 \
    UV_PYTHON_DOWNLOADS=never \
    PYTHONUNBUFFERED=1
WORKDIR /app

# Dependencies first (incl. the spaCy fr/de models from uv.lock) so code changes reuse this layer
COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --no-dev --no-install-project
COPY pipeline ./pipeline
RUN uv sync --frozen --no-dev

RUN useradd --system --no-create-home --shell /usr/sbin/nologin pipeline
USER pipeline
# Exit code: 0 ok, 1 a stage failed, 2 schema missing (run the backend once first)
CMD ["/app/.venv/bin/linguist-pipeline", "run"]
