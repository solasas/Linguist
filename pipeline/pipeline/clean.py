"""Removes website text that extraction leaves in an article: licence and paywall notices, video player and cookie
messages, app promotion, lists of links to other stories, bylines and agency codes.

Works on whole paragraphs of the normalized text and never changes one it keeps. Ingest cleans every new article
before counting its words, so a paid article that is only a teaser and notices is skipped. `linguist-pipeline clean`
does the same for the articles already stored: run it once after changing the rules. repeated_text() finds notices no
rule covers yet.
"""

import hashlib
import re
from collections import Counter
from collections.abc import Sequence
from dataclasses import dataclass

from sqlalchemy import select, update
from sqlalchemy.engine import Engine

from .config import DEFAULT_CEFR_THRESHOLDS
from .db import ContentStatus, content_items, sources
from .embed import DELETE_CHUNKS
from .enrich import analyze, replace_sentences

# A paragraph that starts like one of these is not part of the story.
NOTICES = re.compile("|".join((
    # Der Spiegel: printed copy, AI summary, expired link, feedback, shared account, external content
    r"Dieser Ausdruck wurde am .* lizenziert",
    r"Automatisch erstellt mit KI\b",
    r"War die Zusammenfassung hilfreich\?",
    r"Danke für Ihr Feedback!",
    r"Sie können den Artikel leider nicht mehr aufrufen",
    r"Haben Sie einen Fehler im Text gefunden",
    r"Sie haben weiteres inhaltliches Feedback",
    r"Zum Kontaktformular$",
    r"Mehrfachnutzung erkannt$",
    r"Die gleichzeitige Nutzung von SPIEGEL\+",
    r"Sie können SPIEGEL\+ auf diesem Gerät",
    r"Ich bin damit einverstanden, dass mir externe Inhalte",
    r"(- )?Lesen Sie hier mehr:",
    r"\d+ Min$",
    r"(Foto|Bildquelle):",
    # Tagesschau, Deutsche Welle, Deutschlandfunk
    r"Mehr zum Hintergrund dieser und anderer Korrekturen",
    r"Dieser Nachrichtenüberblick wurde um .* erstellt",
    r"Redaktionsschluss:? \d",
    r"Diese Nachricht wurde am .* im Programm Deutschlandfunk gesendet",
    r"[\w/.-]{2,15} \((dpa|afp|rtr|ap|epd|kna|sid)(, ?\w+)*\)$",
    # France 24, RFI
    r"Une extension de votre navigateur semble bloquer",
    r"Pour afficher ce contenu \S+, il est nécessaire d'autoriser les cookies",
    r"Publié le :( Modifié le :)?$",
    r"(Contenu vidéo|Partager$)",
    r"À (lire|voir|écouter) aussi",
    r"Avec AFP$",
    # 20 Minutes: links to its own sections
    r"(Notre dossier sur|Retrouvez ici notre rubrique|Nos articles sur|Toute l'actu d|Suivez la campagne d|Notre rubrique|La Rubrique Fake Off)",
    # franceinfo: teasers of other stories, video player, programme credits, live comments
    r"(- )?(vidéo|audio)\b",
    r"- .* vidéo \d+ (secondes?|minutes?)( \d+)?$",
    r"Lecture automatique des aperçus vidéos?$",
    r"Activez ou désactivez la lecture automatique",
    r"Ce texte correspond à une partie de la retranscription",
    r"(En semaine|Le week-end)$",
    r"- (Présenté par|Rédacteurs? en chef|Joker) ",
    r": Reportage ",
    r"Participer au live$",
    r"- Nous ne publions pas tous les messages",
    r"Veuillez réessayer avec un fichier image",
    # BBC Hindi, NDTV India, Aaj Tak
    r"यह भी पढ़ें *[:|]",
    r".*पढ़ने के लिए .*क्लिक करें\.?$",
    r"BBC News हिन्दी को चुनें",
    r"बीबीसी के लिए कलेक्टिव न्यूज़रूम की ओर से प्रकाशित",
    r"कृपया नोट करें: नया ऐप",
    r"- (Author,|\.{4,}|पदनाम,|प्रकाशित$|पढ़ने का समय:)",
    r"Related stories$",
)))
# Everything from here on is other stories.
END_OF_STORY = re.compile(r"(Shorts|Voir les autres épisodes|So funktioniert das Quiz des Tages)$")

MAX_LINK_WORDS = 39
REPEATED_IN = 3  # articles of one source
MIN_REPEATED_WORDS = 4  # shorter ones are mostly headings
RECENT_ARTICLES = 100


def word_count(text: str) -> int:
    return len(text.split())


def content_hash(normalized_text: str) -> str:
    return hashlib.sha256(normalized_text.encode("utf-8")).hexdigest()


def clean_text(text: str) -> str:
    """text: normalized. Paragraphs end with a line break, in new articles with a blank line."""
    paragraphs = [p for p in text.split("\n") if p]
    kept = []
    for paragraph in paragraphs:
        if END_OF_STORY.match(paragraph):
            break
        if any(ch.isalnum() for ch in paragraph) and not NOTICES.match(paragraph):
            kept.append(paragraph)
    # A list after the last paragraph links to other stories, unless its items are long (posts of a live report).
    while kept and kept[-1].startswith("- ") and word_count(kept[-1]) <= MAX_LINK_WORDS:
        kept.pop()
    if len(kept) == len(paragraphs):
        return text
    return "\n\n".join(kept)


@dataclass
class CleanResult:
    cleaned: int = 0
    hidden: int = 0  # too little text left, or the same text as another article


def clean_stored(engine: Engine, *, min_words: int, thresholds: Sequence[float] = DEFAULT_CEFR_THRESHOLDS) -> CleanResult:
    """Clean the articles stored before the current rules, each in its own transaction. Sentences that stay keep their
    ids, because learners' saved words point at them. A cleaned article goes back to ENRICHED, so the embed stage
    replaces its vectors. One with too little text left becomes FAILED: out of the feed, but saved words still find
    their sentence."""
    with engine.connect() as conn:
        items = conn.execute(
            select(content_items.c.id, content_items.c.original_lang, content_items.c.clean_text, content_items.c.status)
            .where(content_items.c.status != ContentStatus.FAILED).order_by(content_items.c.id)
        ).all()
    result = CleanResult()
    for item_id, lang, stored, status in items:
        text = clean_text(stored)
        if text == stored:
            continue
        digest = content_hash(text)
        this_item = update(content_items).where(content_items.c.id == item_id)
        with engine.begin() as conn:
            copy = conn.scalar(select(content_items.c.id).where(content_items.c.content_hash == digest)) is not None
            hide = copy or word_count(text) < min_words
            if not copy:  # the hash is unique, so a copy keeps its old text
                conn.execute(this_item.values(clean_text=text, content_hash=digest))
                if status != ContentStatus.INGESTED:  # an INGESTED one has no sentences yet
                    replace_sentences(conn, item_id, lang, analyze(text, lang, thresholds=thresholds))
            if hide:
                conn.execute(this_item.values(status=ContentStatus.FAILED))
                conn.execute(DELETE_CHUNKS, {"id": item_id})
        if hide:
            result.hidden += 1
        else:
            result.cleaned += 1
    return result


def repeated_text(engine: Engine) -> list[tuple[str, str, int]]:
    """(source, paragraph, articles) for paragraphs in several recent articles of a source: probably website text."""
    found = []
    with engine.connect() as conn:
        for source_id, name in conn.execute(select(sources.c.id, sources.c.name).order_by(sources.c.id)).all():
            texts = conn.scalars(
                select(content_items.c.clean_text)
                .where(content_items.c.source_id == source_id, content_items.c.status != ContentStatus.FAILED)
                .order_by(content_items.c.id.desc()).limit(RECENT_ARTICLES)
            )
            counts = Counter(p for text in texts for p in {re.sub(r"\d+", "0", p) for p in text.split("\n")}
                             if word_count(p) >= MIN_REPEATED_WORDS)
            found += [(name, p, n) for p, n in counts.most_common() if n >= REPEATED_IN]
    return found
