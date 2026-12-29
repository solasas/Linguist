"""Entry point: `uv run linguist-pipeline run [ingest enrich embed]` (default: all stages, in that order).
`uv run linguist-pipeline relink` rebuilds the word links of stored articles after the word rules change.
`uv run linguist-pipeline clean` removes website text from stored articles after the rules in clean.py change.
`uv run linguist-pipeline train-taps` trains and tests the model that predicts which words learners look up.
The ingest stage records itself in ingestion_jobs.

Exit codes: 0 = everything worked, 1 = an article failed or a stage crashed, 2 = tables missing."""

import argparse
import logging
import sys

from sqlalchemy.engine import Engine

from .clean import clean_stored, repeated_text
from .config import Settings
from .db import TAP_TABLES, SchemaNotReadyError, check_schema, make_engine
from .embed import Embedder, NvidiaEmbedder, ProviderUnavailableError, embed
from .enrich import enrich, load_nlp, relink
from .genders import learn_genders, none_learned
from .ingest import Fetcher, ingest, make_http_client
from .taps import train_taps

log = logging.getLogger("pipeline")

STAGES = ("ingest", "enrich", "embed")


def drain(stage) -> tuple[int, int]:
    """Run a batch stage until a batch finds no work. Failed rows leave the queue, so this ends."""
    total_done = total_failed = 0
    while True:
        done, failed = stage()
        if done + failed == 0:
            return total_done, total_failed
        total_done += done
        total_failed += failed


def run(stages: list[str], settings: Settings, engine: Engine, embedder: Embedder | None = None) -> int:
    """Returns the process exit code: 0 when everything worked, 1 when something failed."""
    check_schema(engine)
    exit_code = 0

    if "ingest" in stages:
        with make_http_client(settings.http_timeout_seconds) as client:
            result = ingest(engine, Fetcher(client, retries=settings.http_retries),
                            min_words=settings.min_article_words,
                            max_entries_per_source=settings.max_entries_per_source)
        log.info("ingest (job %d): %d sources, %d entries, %d new, skipped %s, %d errors",
                 result.job_id, result.sources, result.found, result.added, result.skipped, len(result.errors))

        for name, paragraph, articles in repeated_text(engine):
            log.warning("ingest: %s repeats this in %d articles, website text? (rules: clean.py) %.100s",
                        name, articles, paragraph)

    if "enrich" in stages:
        done, failed = drain(lambda: enrich(engine, batch_size=settings.batch_size,
                                          thresholds=settings.cefr_thresholds))
        log.info("enrich: %d enriched, %d failed", done, failed)
        if done or none_learned(engine):
            learn_genders(engine, load_nlp)
        exit_code |= 1 if failed else 0

    if "embed" in stages:
        embedder = embedder or NvidiaEmbedder(settings.nvidia_api_key, settings.nvidia_base_url,
                                              settings.embedding_model, settings.embedding_dimensions)
        try:
            done, failed = drain(lambda: embed(engine, embedder, batch_size=settings.batch_size,
                                               embedding_batch_size=settings.embedding_batch_size))
            log.info("embed: %d ready, %d failed", done, failed)
            exit_code |= 1 if failed else 0
        except ProviderUnavailableError as exc:
            log.error("embed: the embedding provider is down, articles stay queued for the next run: %s", exc)
            exit_code = 1

    return exit_code


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(prog="linguist-pipeline")
    sub = parser.add_subparsers(dest="command", required=True)
    run_cmd = sub.add_parser("run", help="run pipeline stages (default: all)")
    run_cmd.add_argument("stages", nargs="*", choices=STAGES, help="default: all stages")
    sub.add_parser("relink", help="rebuild the word links of articles that are already enriched")
    sub.add_parser("clean", help="remove website text from articles that are already stored")
    sub.add_parser("train-taps", help="train and test the model that predicts which words learners look up")
    args = parser.parse_args(argv)

    logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(name)s: %(message)s")
    settings = Settings()
    try:
        if args.command == "relink":
            engine = make_engine(settings.database_url)
            check_schema(engine)
            done, skipped = relink(engine)
            log.info("relink: %d articles, %d skipped", done, skipped)
            return 0
        if args.command == "clean":
            engine = make_engine(settings.database_url)
            check_schema(engine)
            result = clean_stored(engine, min_words=settings.min_article_words, thresholds=settings.cefr_thresholds)
            log.info("clean: %d articles cleaned, %d hidden (too little text left)", result.cleaned, result.hidden)
            return 0
        if args.command == "train-taps":
            engine = make_engine(settings.database_url)
            check_schema(engine, TAP_TABLES)
            print(train_taps(engine))
            return 0
        return run(args.stages or list(STAGES), settings, make_engine(settings.database_url))
    except SchemaNotReadyError as exc:
        log.error("%s", exc)
        return 2
    except Exception:  # e.g. database down, NVIDIA_API_KEY missing
        log.exception("Pipeline run failed")
        return 1


if __name__ == "__main__":
    sys.exit(main())
