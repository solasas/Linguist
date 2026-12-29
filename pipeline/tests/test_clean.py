"""Website text: the rules."""

import pytest

from pipeline.clean import clean_text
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
