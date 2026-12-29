"""Gender is decided from many tagged uses, and left empty rather than guessed."""

from collections import Counter

import pytest
from sqlalchemy import text

from pipeline import main
from pipeline.db import SchemaNotReadyError, check_schema, missing_columns
from pipeline.enrich import enrich, load_nlp
from pipeline.genders import count_votes, decide, learn_genders, none_learned
from test_enrich import make_item
from test_main import SETTINGS

VOTES = {
    "land": Counter(neuter=100, masculine=2), "präsenz": Counter(feminine=6), "mauer": Counter(feminine=9),
    "alter": Counter(neuter=20), "teil": Counter(masculine=30), "ding": Counter(neuter=8), "lager": Counter(neuter=8),
}


@pytest.mark.parametrize(("lemma", "own", "expected"), [
    ("land", None, "neuter"),                                   # one wrong tag does not matter
    ("militärpräsenz", Counter(masculine=1), "feminine"),       # like its last part, against a single wrong tag
    ("brandmauer", Counter(masculine=2), "feminine"),
    ("rechenkapazität", Counter(masculine=9), "feminine"),      # -ität is always feminine
    ("vorsprung", Counter(masculine=5), "masculine"),           # but -sprung is no -ung
    ("stadion", Counter(neuter=5), "neuter"),
    ("urteil", Counter(neuter=24), "neuter"),                   # its own clear votes beat "Teil"
    ("veranstalter", Counter(masculine=2), "masculine"),        # not an "Alter"
    ("holding", Counter(feminine=3), "feminine"),               # not a "Ding"
    ("schlager", Counter(masculine=2), "masculine"),            # not a "Lager"
    ("koffer", Counter(masculine=1), None),                     # a single use is not enough
    ("moment", Counter(masculine=3, neuter=2), None),           # unclear
    ("unbekannt", None, None),
    ("smartphone", Counter(masculine=9), "neuter"),             # a known mistake of the model
])
def test_german(lemma, own, expected):
    assert decide("de", lemma, {**VOTES, lemma: own or VOTES.get(lemma)}) == expected


@pytest.mark.parametrize(("lemma", "own", "expected"), [
    ("capacité", Counter(feminine=14), "feminine"),
    ("nation", Counter(), "feminine"),
    ("bastion", Counter(masculine=2), "masculine"),
    ("député", Counter(masculine=22, feminine=9), None),
    ("grandpère", Counter(), None),                             # no compound rule in French
])
def test_french(lemma, own, expected):
    assert decide("fr", lemma, {"père": Counter(masculine=20), lemma: own}) == expected


def test_only_singular_nouns_vote():
    votes = count_votes(["Das Land ist groß.", "Die Länder sind groß."], load_nlp("de"))
    assert votes["land"] == Counter(neuter=1)


def stored(db) -> dict[str, str | None]:
    with db.connect() as conn:
        rows = conn.execute(text("SELECT lemma, gender FROM vocabulary_items WHERE pos = 'NOUN'")).all()
    return {row.lemma: row.gender for row in rows}


def test_genders_are_learned_from_all_articles_and_repeated_text_counts_once(db):
    make_item(db, "Das Land ist groß. Der Koffer ist schwer.", "https://a.de/1", "a" * 64)
    make_item(db, "Ein Land braucht Regeln. Der Koffer ist schwer.", "https://a.de/2", "b" * 64)
    enrich(db, batch_size=10)
    assert none_learned(db)

    assert learn_genders(db, load_nlp) > 0

    assert stored(db)["land"] == "neuter"
    assert stored(db)["koffer"] is None  # the same sentence twice is one piece of evidence
    assert not none_learned(db)
    assert learn_genders(db, load_nlp) == 0  # nothing left to change


def test_a_wrong_gender_is_corrected_and_an_unsure_one_kept(db):
    make_item(db, "Das Land ist groß. Ein Land braucht Regeln. Der Koffer ist schwer.")
    enrich(db, batch_size=10)
    with db.begin() as conn:
        conn.execute(text("UPDATE vocabulary_items SET gender = 'masculine' WHERE lemma IN ('land', 'koffer')"))
    learn_genders(db, load_nlp)
    assert (stored(db)["land"], stored(db)["koffer"]) == ("neuter", "masculine")


def test_run_fills_genders_for_articles_stored_before_they_existed(db):
    make_item(db, "Das Land ist groß. Ein Land braucht Regeln.")
    enrich(db, batch_size=10)
    assert main.run(["enrich"], SETTINGS, db) == 0  # nothing new to enrich
    assert stored(db)["land"] == "neuter"


def test_an_older_schema_is_reported(db):
    assert missing_columns(db) == set()
    with db.begin() as conn:
        conn.execute(text("ALTER TABLE vocabulary_items RENAME COLUMN gender TO gender_old"))
    try:
        with pytest.raises(SchemaNotReadyError, match="vocabulary_items.gender"):
            check_schema(db)
    finally:
        with db.begin() as conn:
            conn.execute(text("ALTER TABLE vocabulary_items RENAME COLUMN gender_old TO gender"))
