"""Grammatical gender of nouns -> vocabulary_items.gender, which the backend serves instead of asking the LLM
(it guesses wrong too often).

spaCy tags every noun in its sentence. One tag can be wrong, so a noun's gender is decided from all of them:
  1. endings that have one gender (-ung, -heit, -tion, ...);
  2. a clear majority over several sentences;
  3. German compounds: the gender of the last part ("Militärpräsenz" like "Präsenz");
  4. a clear majority over a few sentences.
Without clear evidence nothing is stored, and the app shows no article: better than a wrong one. Hindi has no
model, so its nouns have none.
"""

import logging
import re
from collections import Counter, defaultdict
from collections.abc import Iterable, Mapping

from sqlalchemy import bindparam, select, update
from sqlalchemy.engine import Engine

from .db import ContentStatus, content_items, content_sentences, vocabulary_items

log = logging.getLogger(__name__)

GENDERS = {"Masc": "masculine", "Fem": "feminine", "Neut": "neuter"}
LANGUAGES = ("de", "fr")
MAX_ARTICLES = 500  # newest per language and run, so a run stays short as articles pile up

MANY, HEAD, FEW = 4, 5, 2  # votes needed: on its own, as the last part of a compound, without other evidence
CLEAR_SHARE = 0.75

FEMININE_ENDINGS = {
    "de": re.compile(r".{3,}(?<!spr)(?<!schw)(ung|heit|keit|schaft|ität|tion|ssion)$"),  # not Sprung, Schwung
    "fr": re.compile(r"(?!bastion$).{2,}(tion|ssion)$"),
}
# Words that often only look like the last part (Veranstalter, Strompreise, Thermometer) or have two genders (Teil).
NOT_A_HEAD = frozenset({"alter", "danke", "meter", "osten", "reise", "teil"})

# Nouns spaCy keeps getting wrong. Add one here when a wrong article is reported.
CORRECTIONS = {
    ("de", "meerbusen"): "masculine",
    ("de", "smartphone"): "neuter",
    ("fr", "interview"): "feminine",
}

Votes = Mapping[str, Counter]


def _majority(votes: Counter | None, least: int) -> str | None:
    if not votes:
        return None
    gender, count = votes.most_common(1)[0]
    return gender if count >= least and count >= CLEAR_SHARE * votes.total() else None


def _from_head(lemma: str, votes: Votes) -> str | None:
    """The gender of the longest known noun a German compound ends with."""
    for start in range(3, len(lemma) - 3):
        head = lemma[start:]
        if lemma[:start] == "sch" or (start == 3 and len(head) < 5) or head in NOT_A_HEAD:
            continue  # "schlager" is no "Lager", "holding" no "Ding"
        if FEMININE_ENDINGS["de"].match(head):
            return "feminine"
        if gender := _majority(votes.get(head), HEAD):
            return gender
    return None


def decide(lang: str, lemma: str, votes: Votes) -> str | None:
    """votes: how often each noun (lower-case lemma) was tagged with each gender."""
    if known := CORRECTIONS.get((lang, lemma)):
        return known
    if FEMININE_ENDINGS[lang].match(lemma):
        return "feminine"
    own = votes.get(lemma)
    return (_majority(own, MANY)
            or (_from_head(lemma, votes) if lang == "de" else None)
            or _majority(own, FEW))


def count_votes(sentences: Iterable[str], nlp) -> dict[str, Counter]:
    """Only singular nouns: in the plural the articles do not show the gender and the model has to guess."""
    votes: dict[str, Counter] = defaultdict(Counter)
    for doc in nlp.pipe(sentences, batch_size=64):
        for tok in doc:
            if tok.pos_ == "NOUN" and tok.is_alpha and tok.morph.get("Number") == ["Sing"]:
                for gender in tok.morph.get("Gender")[:1]:
                    votes[tok.lemma_.lower()][GENDERS[gender]] += 1
    return votes


def learn_genders(engine: Engine, nlp_for) -> int:
    """Decide the genders again from the newest articles and store those that changed. Returns how many changed.
    nlp_for: language -> spaCy model. A noun without clear evidence keeps what is stored."""
    changed = 0
    for lang in LANGUAGES:
        newest = (select(content_items.c.id)
                  .where(content_items.c.original_lang == lang,
                         content_items.c.status.in_([ContentStatus.ENRICHED, ContentStatus.READY]))
                  .order_by(content_items.c.id.desc()).limit(MAX_ARTICLES))
        with engine.connect() as conn:
            # distinct: text a site repeats under every article counts once
            sentences = conn.scalars(select(content_sentences.c.text).distinct()
                                     .where(content_sentences.c.content_item_id.in_(newest))).all()
            nouns = conn.execute(select(vocabulary_items.c.id, vocabulary_items.c.lemma, vocabulary_items.c.gender)
                                 .where(vocabulary_items.c.lang == lang, vocabulary_items.c.pos == "NOUN")).all()
        if not sentences or not nouns:
            continue
        votes = count_votes(sentences, nlp_for(lang))
        decided = [(n, decide(lang, n.lemma, votes)) for n in nouns]
        rows = [{"item": n.id, "new": gender} for n, gender in decided if gender and gender != n.gender]
        if rows:
            with engine.begin() as conn:
                conn.execute(update(vocabulary_items).where(vocabulary_items.c.id == bindparam("item"))
                             .values(gender=bindparam("new")), rows)
        changed += len(rows)
        log.info("genders: %s, %d of %d nouns have one, %d changed", lang,
                 sum(1 for n, gender in decided if gender or n.gender), len(nouns), len(rows))
    return changed


def none_learned(engine: Engine) -> bool:
    """True until the first run, e.g. for articles stored before genders existed."""
    with engine.connect() as conn:
        return conn.scalar(select(vocabulary_items.c.id).where(vocabulary_items.c.gender.is_not(None)).limit(1)) is None
