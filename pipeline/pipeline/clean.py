"""Removes website text that extraction leaves in an article: licence and paywall notices, video player and cookie
messages, app promotion, lists of links to other stories, bylines and agency codes.

Works on whole paragraphs of the normalized text and never changes one it keeps. Ingest cleans every new article
before counting its words, so a paid article that is only a teaser and notices is skipped.
"""

import hashlib
import re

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
