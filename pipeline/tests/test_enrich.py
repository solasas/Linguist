import pytest
from pydantic import ValidationError
from sqlalchemy import delete, func, select, update

from pipeline.config import DEFAULT_CEFR_THRESHOLDS, Settings
from pipeline.db import content_items, content_sentences, content_vocabulary, vocabulary_items
from pipeline.enrich import (
    CEFR_LEVELS, VOCABULARY_POS, Features, analyze, cefr_for, difficulty_score, enrich, features, frequency_ranks,
    load_nlp, relink,
)

from conftest import add_source
from samples import FRENCH_TEXT, GERMAN_EASY, GERMAN_HARD


# ------------------------------------------------------------------ difficulty (plain code)

def test_hard_german_text_scores_higher_than_easy_one():
    easy, hard = analyze(GERMAN_EASY, "de"), analyze(GERMAN_HARD, "de")

    assert hard.difficulty > easy.difficulty
    assert hard.features.avg_sentence_words > easy.features.avg_sentence_words
    assert hard.features.rare_share > easy.features.rare_share
    assert hard.features.avg_word_chars > easy.features.avg_word_chars
    assert CEFR_LEVELS.index(hard.cefr_estimate) > CEFR_LEVELS.index(easy.cefr_estimate)
    assert easy.cefr_estimate in ("A1", "A2") and hard.cefr_estimate in ("C1", "C2")


def test_each_feature_raises_the_score_and_the_score_stays_between_0_and_1():
    base = Features(10, 0.2, 5)
    assert difficulty_score(Features(20, 0.2, 5)) > difficulty_score(base)
    assert difficulty_score(Features(10, 0.3, 5)) > difficulty_score(base)
    assert difficulty_score(Features(10, 0.2, 6)) > difficulty_score(base)
    assert difficulty_score(Features(0, 0, 0)) == 0.0
    assert difficulty_score(Features(100, 1, 20)) == 1.0


def test_features_count_words_outside_the_top_2000():
    f = features(["Haus", "ist", "Gebäudeenergiegesetz", "Novellierung"], 2, "de")
    assert f.avg_sentence_words == 2
    assert f.rare_share == pytest.approx(0.5)
    assert f.avg_word_chars == pytest.approx((4 + 3 + 20 + 12) / 4)
    assert features([], 0, "de") == Features(0.0, 0.0, 0.0)


@pytest.mark.parametrize("score, level", [
    (0.0, "A1"), (0.199, "A1"), (0.2, "A2"), (0.4, "B1"), (0.6, "B2"), (0.7, "C1"), (0.8, "C2"), (1.0, "C2"),
])
def test_cefr_default_thresholds(score, level):
    assert cefr_for(score) == level


def test_cefr_uses_given_thresholds_and_is_monotonic():
    assert cefr_for(0.15, (0.1, 0.2, 0.3, 0.4, 0.5)) == "A2"
    indexes = [CEFR_LEVELS.index(cefr_for(i / 100)) for i in range(101)]
    assert indexes == sorted(indexes)


def test_thresholds_come_from_config_and_are_validated(monkeypatch):
    monkeypatch.setenv("DATABASE_URL", "postgresql+psycopg://x@localhost/x")
    assert Settings().cefr_thresholds == DEFAULT_CEFR_THRESHOLDS
    monkeypatch.setenv("CEFR_THRESHOLDS", "[0.1, 0.2, 0.3, 0.4, 0.5]")
    assert Settings().cefr_thresholds == (0.1, 0.2, 0.3, 0.4, 0.5)
    monkeypatch.setenv("CEFR_THRESHOLDS", "[0.5, 0.2, 0.3, 0.4, 0.6]")
    with pytest.raises(ValidationError):
        Settings()


def test_frequency_ranks_put_common_words_first():
    ranks = frequency_ranks("de")
    assert ranks["die"] < 10
    assert ranks["regierung"] < 5000


# ------------------------------------------------------------------ analysis

def test_model_is_loaded_once():
    assert load_nlp("de") is load_nlp("de")


def test_sentences_keep_position_and_offsets():
    result = analyze(GERMAN_EASY, "de")
    assert [s.position for s in result.sentences] == list(range(7))
    for s in result.sentences:
        assert GERMAN_EASY[s.char_start:s.char_end] == s.text
        for word in s.words:
            assert s.text[word.char_start:word.char_end] == word.surface


def test_vocabulary_is_content_words_without_stop_words_numbers_or_names():
    result = analyze("Anna kauft 3 spannende Bücher. Sie liest die Bücher sehr gern in Berlin.", "de")
    words = [w for s in result.sentences for w in s.words]
    lemmas = {w.lemma for w in words}

    assert all(w.pos in VOCABULARY_POS for w in words)
    assert {"kaufen", "spannend", "buch", "lesen"} <= lemmas
    assert not lemmas & {"anna", "berlin", "3", "sie", "der", "in", "sehr", "gern"}  # names, number, stop words


def test_each_vocabulary_item_is_linked_in_every_sentence_it_appears_in():
    result = analyze("Anna kauft neue Bücher. Sie liest die Bücher gern.", "de")
    first, second = result.sentences
    assert ("buch", "NOUN") in {(w.lemma, w.pos) for w in first.words}
    assert ("buch", "NOUN") in {(w.lemma, w.pos) for w in second.words}


def test_french_articles_use_the_french_model():
    result = analyze(FRENCH_TEXT, "fr")
    assert ("gouvernement", "NOUN") in {(w.lemma, w.pos) for s in result.sentences for w in s.words}


# ------------------------------------------------------------------ storage

def make_item(db, text=GERMAN_EASY, url="https://news.example.de/a", content_hash="a" * 64, lang="de") -> int:
    with db.begin() as conn:
        source_id = conn.scalar(select(content_items.c.source_id).limit(1))
    source_id = source_id or add_source(db)
    with db.begin() as conn:
        return conn.execute(content_items.insert().values(
            source_id=source_id, url=url, title="Titel", original_lang=lang,
            clean_text=text, content_hash=content_hash, status="INGESTED",
        ).returning(content_items.c.id)).scalar_one()


def count(db, table):
    with db.connect() as conn:
        return conn.scalar(select(func.count()).select_from(table))


def snapshot(db):
    with db.connect() as conn:
        return (
            conn.execute(select(content_sentences.c.position, content_sentences.c.text)
                         .order_by(content_sentences.c.position)).all(),
            conn.execute(select(vocabulary_items.c.lemma, vocabulary_items.c.pos, content_vocabulary.c.surface_form)
                         .join(content_vocabulary).order_by(vocabulary_items.c.lemma, vocabulary_items.c.pos)).all(),
            count(db, vocabulary_items),
        )


def test_enrich_stores_sentences_vocabulary_and_level(db):
    item_id = make_item(db, GERMAN_HARD)

    assert enrich(db, batch_size=10) == (1, 0)

    with db.connect() as conn:
        item = conn.execute(select(content_items).where(content_items.c.id == item_id)).one()
        link = conn.execute(
            select(content_vocabulary.c.surface_form, content_vocabulary.c.char_start, content_vocabulary.c.char_end,
                   content_sentences.c.text, content_sentences.c.position, vocabulary_items)
            .join(content_sentences, content_sentences.c.id == content_vocabulary.c.sentence_id)
            .join(vocabulary_items, vocabulary_items.c.id == content_vocabulary.c.vocabulary_item_id)
            .where(vocabulary_items.c.lemma == "bundesregierung")
        ).one()
    assert item.status == "ENRICHED"
    assert item.cefr_estimate in ("C1", "C2")
    assert 0.0 <= item.difficulty_score <= 1.0
    assert count(db, content_sentences) == 2
    assert (link.lang, link.pos, link.position) == ("de", "NOUN", 0)
    assert link.text[link.char_start:link.char_end] == "Bundesregierung"
    assert enrich(db, batch_size=10) == (0, 0)  # nothing left with status INGESTED


def test_every_occurrence_of_a_word_is_linked_in_its_own_sentence(db):
    make_item(db, "Das Haus ist alt. Das Haus ist auch sehr groß.")
    enrich(db, batch_size=10)
    assert haus_positions(db) == [0, 1]


def haus_positions(db):
    with db.connect() as conn:
        return conn.scalars(select(content_sentences.c.position)
                            .join(content_vocabulary, content_vocabulary.c.sentence_id == content_sentences.c.id)
                            .join(vocabulary_items).where(vocabulary_items.c.lemma == "haus")
                            .order_by(content_sentences.c.position)).all()


def test_relink_restores_links_and_keeps_sentence_ids(db):
    item_id = make_item(db, "Das Haus ist alt. Das Haus ist auch sehr groß.")
    enrich(db, batch_size=10)
    ids = select(content_sentences.c.id).order_by(content_sentences.c.id)
    with db.begin() as conn:
        before = conn.scalars(ids).all()
        conn.execute(delete(content_vocabulary))
    assert relink(db) == (1, 0)
    assert haus_positions(db) == [0, 1]
    with db.begin() as conn:
        assert conn.scalars(ids).all() == before
        conn.execute(update(content_items).where(content_items.c.id == item_id).values(clean_text="Ein anderer Text."))
    assert relink(db) == (0, 1)
    assert haus_positions(db) == [0, 1]


def test_rerun_of_the_same_article_gives_the_same_rows(db):
    item_id = make_item(db)
    enrich(db, batch_size=10)
    before = snapshot(db)

    with db.begin() as conn:
        conn.execute(update(content_items).where(content_items.c.id == item_id).values(status="INGESTED"))
    assert enrich(db, batch_size=10) == (1, 0)

    assert snapshot(db) == before


def test_vocabulary_items_are_upserted_and_shared_across_articles(db):
    make_item(db)
    enrich(db, batch_size=10)
    vocab_before = count(db, vocabulary_items)

    make_item(db, GERMAN_EASY + " Das Haus ist alt.", url="https://news.example.de/b", content_hash="b" * 64)
    enrich(db, batch_size=10)

    assert count(db, vocabulary_items) == vocab_before + 1  # only "alt" is new
    with db.connect() as conn:
        haus_links = conn.scalar(select(func.count()).select_from(content_vocabulary)
                                 .join(vocabulary_items).where(vocabulary_items.c.lemma == "haus"))
    assert haus_links == 3  # every occurrence: one in the first article, two in the second


def test_one_failing_article_does_not_stop_the_batch(db):
    bad = make_item(db, "KAPUTT " + GERMAN_EASY)
    good = make_item(db, GERMAN_HARD, url="https://news.example.de/b", content_hash="b" * 64)
    real = load_nlp("de")

    def flaky_nlp(text):
        if text.startswith("KAPUTT"):
            raise RuntimeError("model crashed")
        return real(text)

    assert enrich(db, batch_size=10, nlp=flaky_nlp) == (1, 1)
    with db.connect() as conn:
        status = dict(conn.execute(select(content_items.c.id, content_items.c.status)).all())
        sentence_items = set(conn.execute(select(content_sentences.c.content_item_id)).scalars())
    assert status == {bad: "FAILED", good: "ENRICHED"}
    assert sentence_items == {good}
