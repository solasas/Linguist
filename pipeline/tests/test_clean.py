"""Website text: the rules, and cleaning articles that are already stored."""

import pytest
from sqlalchemy import insert, select, update

from pipeline.clean import CleanResult, clean_stored, clean_text, content_hash, repeated_text
from pipeline.db import content_items, content_sentences, content_vocabulary
from pipeline.enrich import enrich

from conftest import add_source

SPIEGEL = [
    "Dieser Ausdruck wurde am 27.12.2026 erstellt und ist ausschließlich für den persönlichen Gebrauch lizenziert. "
    "Andere Nutzungen verletzen das Urheberrecht",
    "Automatisch erstellt mit KI. Mehr Informationen dazu hier.",
    "Zum Kontaktformular",
    "Mehrfachnutzung erkannt",
]
STORY = ["Die Stadt baut ein neues Haus.", "Viele Menschen freuen sich über das Haus."]


def text(*paragraphs: str) -> str:
    return "\n\n".join(paragraphs)


@pytest.mark.parametrize("notice", [
    *SPIEGEL,
    "Redaktionsschluss: 17.30 Uhr (MEZ) - dieser Artikel wird nicht weiter aktualisiert.",
    "Diese Nachricht wurde am 27.11.2026 im Programm Deutschlandfunk gesendet.",
    "pgr/se/jj (dpa, afp, rtr, ap)",
    "Une extension de votre navigateur semble bloquer le chargement du lecteur vidéo.",
    "Pour afficher ce contenu YouTube, il est nécessaire d'autoriser les cookies de mesure d'audience.",
    "Publié le : Modifié le :",
    "- Le défilé de la journée vidéo 1 minute 54",
    "BBC News हिन्दी को चुनें और पाइए न्यूज़ अलर्ट",
    "- पढ़ने का समय: 7 मिनट",
    "यह भी पढ़ें: केरल की बहादुर टीचर",
    "À lire aussiLa stratégie de la France en Indo-Pacifique",
    "Mehr zum Hintergrund dieser und anderer Korrekturen finden Sie hier: tagesschau.de/korrekturen",
    "-",
])
def test_notices_are_removed_wherever_they_are(notice):
    assert clean_text(text(notice, *STORY)) == text(*STORY)
    assert clean_text(text(STORY[0], notice, STORY[1])) == text(*STORY)


@pytest.mark.parametrize("paragraph", [
    "Mehrfachnutzung erkannt hat die Polizei bei zwei Ausweisen.",
    "Die Vidéothek schließt.",
    "Vidéos et photos circulent depuis samedi.",
    "Partager la route reste difficile à Paris.",
    "Shorts und T-Shirts sind im Büro verboten.",
    "Er sagte der Zeitung (dpa), das Haus sei alt.",
])
def test_similar_sentences_of_a_story_stay(paragraph):
    assert clean_text(text(paragraph, *STORY)) == text(paragraph, *STORY)


def test_a_list_inside_a_story_stays_but_links_after_it_go():
    items = ["- 2,6 Millionen in Malawi", "- 1,8 Millionen in Mosambik"]
    assert clean_text(text(STORY[0], *items, STORY[1])) == text(STORY[0], *items, STORY[1])
    assert clean_text(text(*STORY, *items)) == text(*STORY)


def test_posts_of_a_live_report_stay():
    post = "- franceinfo Il y a 0 sec " + "Le candidat parle de son programme. " * 7
    assert clean_text(text(*STORY, post.strip(), "- Un lien vers une autre histoire")) == text(*STORY, post.strip())


def test_other_stories_after_the_end_are_cut():
    assert clean_text(text(*STORY, "Shorts", "Une autre histoire.")) == text(*STORY)


def test_older_articles_have_single_line_breaks():
    assert clean_text("\n".join([SPIEGEL[0], *STORY])) == text(*STORY)
    assert clean_text("\n".join(STORY)) == "\n".join(STORY)


# ------------------------------------------------------------------ stored articles

def add_item(engine, source_id: int, number: int, body: str) -> int:
    with engine.begin() as conn:
        return conn.execute(insert(content_items).values(
            source_id=source_id, url=f"https://news.example.de/{number}", title="Titel", original_lang="de",
            clean_text=body, content_hash=content_hash(body), status="INGESTED",
        ).returning(content_items.c.id)).scalar_one()


def sentences(engine, item_id: int) -> dict[str, int]:
    with engine.connect() as conn:
        rows = conn.execute(select(content_sentences).where(content_sentences.c.content_item_id == item_id)
                            .order_by(content_sentences.c.position)).all()
        body = conn.scalar(select(content_items.c.clean_text).where(content_items.c.id == item_id))
    assert [r.position for r in rows] == list(range(len(rows)))
    assert all(body[r.char_start:r.char_end] == r.text for r in rows)
    return {r.text: r.id for r in rows}


def item(engine, item_id: int):
    with engine.connect() as conn:
        return conn.execute(select(content_items).where(content_items.c.id == item_id)).one()


def test_stored_articles_are_cleaned_and_keep_the_ids_of_their_sentences(db):
    item_id = add_item(db, add_source(db, lang="de"), 1, text(SPIEGEL[0], STORY[0], SPIEGEL[2], STORY[1]))
    enrich(db, batch_size=10)
    with db.begin() as conn:
        conn.execute(update(content_items).values(status="READY"))
    before = sentences(db, item_id)

    assert clean_stored(db, min_words=5) == CleanResult(cleaned=1)

    after = sentences(db, item_id)
    assert list(after) == STORY
    assert any("Urheberrecht" in old and STORY[0] in old for old in before)  # spaCy joined the notice and the sentence
    assert list(after.values()) == [i for old, i in before.items() if any(s in old for s in STORY)]
    stored = item(db, item_id)
    assert stored.clean_text == text(*STORY)
    assert stored.content_hash == content_hash(text(*STORY))
    assert stored.status == "ENRICHED"  # embedded again
    with db.connect() as conn:
        linked = set(conn.scalars(select(content_vocabulary.c.sentence_id)))
    assert linked == set(after.values())
    assert clean_stored(db, min_words=5) == CleanResult()


def test_a_teaser_or_a_second_copy_is_hidden_but_kept(db):
    source = add_source(db, lang="de")
    teaser = add_item(db, source, 1, text(SPIEGEL[0], "Nur ein Satz."))
    original = add_item(db, source, 2, text(*STORY))
    copy = add_item(db, source, 3, text(*STORY, SPIEGEL[2]))
    enrich(db, batch_size=10)

    assert clean_stored(db, min_words=5) == CleanResult(hidden=2)

    assert [item(db, i).status for i in (teaser, original, copy)] == ["FAILED", "ENRICHED", "FAILED"]
    assert list(sentences(db, teaser)) == ["Nur ein Satz."]


def test_articles_that_are_not_enriched_yet_only_change_their_text(db):
    item_id = add_item(db, add_source(db, lang="de"), 1, text(SPIEGEL[0], *STORY))
    assert clean_stored(db, min_words=5) == CleanResult(cleaned=1)
    assert item(db, item_id).status == "INGESTED"
    assert item(db, item_id).clean_text == text(*STORY)


def test_unknown_repeated_paragraphs_are_reported(db):
    source = add_source(db, lang="de")
    for n in range(3):
        add_item(db, source, n, text(f"Geschichte Nummer {n} ist neu und anders als {'x' * n}.",
                                     f"Lesen Sie auch unseren Newsletter {n}", "Kurze Überschrift"))
    assert repeated_text(db) == [("Test", "Lesen Sie auch unseren Newsletter 0", 3)]
