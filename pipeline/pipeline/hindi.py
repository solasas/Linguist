"""Hindi sentences and words in plain code: spaCy has no trained Hindi model (no lemmas, no parts of speech).

  - sentences end at । ॥ ? ! | or a full stop followed by a space (many Hindi sites write "." instead of "।"),
    and at line breaks; titles and initials ("डॉ. सिंह", "पी. चिदंबरम") do not end one;
  - words are runs of Devanagari letters with their vowel signs;
  - vocabulary skips stop words (spaCy's list plus auxiliaries) and words missing from wordfreq's Hindi list:
    without part-of-speech tags those are mostly names, which German and French skip as proper nouns;
    well-known names in that list are skipped by hindi_names.tsv (Hindi has no capital letters to go by);
    names that are also ordinary words, like कमल "lotus", are left out of it on purpose;
  - the lemma undoes only regular plural endings, and only when the result is itself a known word. Other
    forms (verbs above all) stay as written, so two forms of a verb are two vocabulary items.
"""

import re
import unicodedata
from collections.abc import Container
from functools import lru_cache
from pathlib import Path

# Universal POS tag "X" = not determined.
POS_UNKNOWN = "X"

# Devanagari letters, vowel signs and marks, without danda (U+0964/5), digits and the abbreviation sign.
WORD = re.compile(r"[\u0900-\u0963\u0971-\u097F]+")

_SENTENCE_END = re.compile(r"[।॥?!|]+[\"'”’)]*|\.+[\"'”’)]*(?=\s|$)|\n+")
_TITLES = frozenset({"डॉ", "डा", "प्रो", "श्री", "श्रीमती", "सुश्री", "पं", "मो", "कु", "रु", "नं", "सं", "लि"})
# English letters spelled out, as in initials: "ए. पी. जे."
_LETTERS = frozenset(
    "ए बी सी डी ई एफ जी एच आई जे के एल एम एन ओ पी क्यू आर एस टी यू वी डब्ल्यू एक्स वाई जेड".split())

# Forms of "to be", "to go" and other helpers missing from spaCy's stop words.
_AUXILIARIES = frozenset(
    "हूं हूँ हैं हो था थे थी थीं होगा होगी होंगे होने होता होती होते हुआ हुई हुए रहा रही रहे गया गई गए गयी गये "
    "जा जाता जाती जाते जाने जाए जाएगा जाएगी जाएंगे दिया दी दिए लिया ली लिए कर करने किया की किए नहीं यह वह ये वे "
    "मैं हम तुम आप मुझे हमें उन्हें इन्हें उन्होंने इन्होंने जिन्हें जिसे जिसने किसी कोई कुछ क्या क्यों कैसे कहां कहाँ "
    "वाला वाली वाले चाहिए सकता सकती सकते".split())

# (ending, replacement), longest first. Only regular plural and oblique-plural noun endings.
_PLURALS = (("ियों", "ी"), ("ियों", "ि"), ("ियां", "ी"), ("ियाँ", "ी"), ("ाओं", "ा"), ("ाएं", "ा"), ("ाएँ", "ा"),
            ("ुओं", "ु"), ("ुओं", "ू"), ("ों", ""), ("ों", "ा"), ("ें", ""))


@lru_cache(maxsize=1)
def stop_words() -> frozenset[str]:
    from spacy.lang.hi.stop_words import STOP_WORDS
    return frozenset(STOP_WORDS) | _AUXILIARIES


@lru_cache(maxsize=1)
def names() -> frozenset[str]:
    """Well-known people and places, without the dot below (sites write names both ways)."""
    lines = (Path(__file__).parent / "hindi_names.tsv").read_text(encoding="utf-8").splitlines()
    return frozenset(_plain(line.split("\t")[0]) for line in lines if line)


def is_name(word: str) -> bool:
    return _plain(word) in names()


def _plain(word: str) -> str:
    return unicodedata.normalize("NFD", word).replace("\u093C", "")


def sentence_spans(text: str) -> list[tuple[int, int]]:
    """[start, end) of each sentence, without surrounding spaces."""
    spans: list[tuple[int, int]] = []
    start = 0

    def add(end: int) -> None:
        piece = text[start:end]
        stripped = piece.strip()
        if stripped:
            left = start + len(piece) - len(piece.lstrip())
            spans.append((left, left + len(stripped)))

    for match in _SENTENCE_END.finditer(text):
        if match.group() == "." and _is_abbreviation(text[start:match.start()]):
            continue
        add(match.end())
        start = match.end()
    add(len(text))
    return spans


def _is_abbreviation(before: str) -> bool:
    last = before.split()[-1] if before.split() else ""
    # "के" is also the common word "of", which never ends a sentence, so treating it as an initial is safe.
    return last.lstrip("(\"'“‘") in _TITLES or any(part in _LETTERS for part in last.split(".")[-1:])


def lemma(word: str, known: Container[str]) -> str:
    """The singular when [word] has a regular plural ending and the singular is a known word; else [word]."""
    for ending, replacement in _PLURALS:
        if word.endswith(ending) and len(word) > len(ending) + 1:
            candidate = word[: -len(ending)] + replacement
            if candidate in known:
                return candidate
    return word


def letters(word: str) -> int:
    """Length in letters, not counting vowel signs and marks (किसानों = 3)."""
    return sum(1 for ch in word if ch.isalpha())
