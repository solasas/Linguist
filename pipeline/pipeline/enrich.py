"""Stage 2: content_items with status INGESTED -> sentences, vocabulary and difficulty -> ENRICHED.

spaCy (one model per language, loaded once) splits sentences and gives lemma + POS; Hindi has no model and
uses the plain code in hindi.py. Everything else is plain code:
  - vocabulary: NOUN, VERB, ADJ and ADV lemmas, without stop words, numbers or proper nouns; each
    vocabulary item is linked at every place it appears;
  - difficulty_score in [0, 1] from average sentence length, the share of words outside the language's
    2,000 most frequent words (wordfreq) and average word length; mapped to CEFR with the thresholds
    from config.py.

Each article is stored in its own transaction. Reruns are safe: an article's old sentences and links are
replaced, and vocabulary items are upserted on (lang, lemma, pos).
"""

import logging
from collections.abc import Sequence
from dataclasses import dataclass, field
from functools import lru_cache

import spacy
from sqlalchemy import delete, select, update
from sqlalchemy.dialects.postgresql import insert
from sqlalchemy.engine import Engine
from wordfreq import top_n_list

from . import hindi
from .config import DEFAULT_CEFR_THRESHOLDS
from .db import ContentStatus, content_items, content_sentences, content_vocabulary, vocabulary_items

log = logging.getLogger(__name__)

SPACY_MODELS = {"de": "de_core_news_sm", "fr": "fr_core_news_sm"}
VOCABULARY_POS = frozenset({"NOUN", "VERB", "ADJ", "ADV"})
CEFR_LEVELS = ("A1", "A2", "B1", "B2", "C1", "C2")

# ------------------------------------------------------------------ difficulty (plain code)

COMMON_WORDS = 2_000            # "frequent" = in the language's top 2,000 (wordfreq)
RANKED_WORDS = 50_000           # stored as vocabulary_items.frequency_rank
# Each feature is scaled to [0, 1] between an "easy" and a "hard" value, then weighted.
SENTENCE_WORDS = (5.0, 25.0)    # average words per sentence
RARE_SHARE = (0.05, 0.40)       # share of words outside the top 2,000
WORD_CHARS = (4.0, 7.0)         # average letters per word
# Devanagari vowel signs are not letters, so Hindi words count as shorter (news averages about 2.5 letters).
HINDI_WORD_CHARS = (2.0, 3.0)
WEIGHTS = {"sentence_length": 0.3, "rare_share": 0.5, "word_length": 0.2}


@dataclass(frozen=True)
class Features:
    avg_sentence_words: float
    rare_share: float
    avg_word_chars: float


def _scale(value: float, bounds: tuple[float, float]) -> float:
    low, high = bounds
    return min(max((value - low) / (high - low), 0.0), 1.0)


def difficulty_score(f: Features, word_chars: tuple[float, float] = WORD_CHARS) -> float:
    score = (WEIGHTS["sentence_length"] * _scale(f.avg_sentence_words, SENTENCE_WORDS)
             + WEIGHTS["rare_share"] * _scale(f.rare_share, RARE_SHARE)
             + WEIGHTS["word_length"] * _scale(f.avg_word_chars, word_chars))
    return round(score, 4)


def cefr_for(score: float, thresholds: Sequence[float] = DEFAULT_CEFR_THRESHOLDS) -> str:
    """thresholds are the upper bounds of A1, A2, B1, B2 and C1; anything above the last is C2."""
    for upper, level in zip(thresholds, CEFR_LEVELS):
        if score < upper:
            return level
    return "C2"


@lru_cache(maxsize=4)
def frequency_ranks(lang: str) -> dict[str, int]:
    """1 = most frequent word in wordfreq's list for the language."""
    return {word: rank for rank, word in enumerate(top_n_list(lang, RANKED_WORDS), start=1)}


def features(words: list[str], sentence_count: int, lang: str) -> Features:
    """words: the article's words (letters only, proper nouns removed), as written."""
    if not words or sentence_count <= 0:
        return Features(0.0, 0.0, 0.0)
    ranks = frequency_ranks(lang)
    rare = sum(1 for w in words if ranks.get(w.lower(), COMMON_WORDS + 1) > COMMON_WORDS)
    return Features(
        avg_sentence_words=len(words) / sentence_count,
        rare_share=rare / len(words),
        avg_word_chars=sum(len(w) for w in words) / len(words),
    )


# ------------------------------------------------------------------ analysis

@dataclass
class VocabWord:
    surface: str
    lemma: str
    pos: str
    char_start: int  # relative to the sentence
    char_end: int


@dataclass
class SentenceData:
    position: int
    text: str
    char_start: int  # relative to clean_text
    char_end: int
    words: list[VocabWord] = field(default_factory=list)  # every occurrence of a vocabulary item


@dataclass
class Analysis:
    sentences: list[SentenceData]
    features: Features
    difficulty: float
    cefr_estimate: str


@lru_cache(maxsize=4)
def load_nlp(lang: str):
    """Loaded once per language and process."""
    return spacy.load(SPACY_MODELS[lang], disable=["ner"])


def is_vocabulary(tok) -> bool:
    return tok.pos_ in VOCABULARY_POS and tok.is_alpha and not tok.is_stop and not tok.like_num


def analyze(text: str, lang: str, nlp=None, thresholds: Sequence[float] = DEFAULT_CEFR_THRESHOLDS) -> Analysis:
    if lang == "hi":
        return analyze_hindi(text, thresholds)
    doc = (nlp or load_nlp(lang))(text)
    sentences: list[SentenceData] = []
    words: list[str] = []
    for sent in doc.sents:
        stripped = sent.text.strip()
        if not stripped:
            continue
        start = sent.start_char + (len(sent.text) - len(sent.text.lstrip()))
        data = SentenceData(len(sentences), stripped, start, start + len(stripped))
        for tok in sent:
            if tok.is_alpha and tok.pos_ != "PROPN":
                words.append(tok.text)
            if is_vocabulary(tok):
                data.words.append(VocabWord(tok.text, (tok.lemma_ or tok.text).lower(), tok.pos_,
                                            tok.idx - start, tok.idx - start + len(tok.text)))
        sentences.append(data)
    f = features(words, len(sentences), lang)
    score = difficulty_score(f)
    return Analysis(sentences, f, score, cefr_for(score, thresholds))


def analyze_hindi(text: str, thresholds: Sequence[float] = DEFAULT_CEFR_THRESHOLDS) -> Analysis:
    """Like analyze, with the plain-code rules of hindi.py. Every vocabulary item gets the POS "X" (unknown)."""
    ranks = frequency_ranks("hi")
    sentences: list[SentenceData] = []
    words: list[str] = []
    for start, end in hindi.sentence_spans(text):
        data = SentenceData(len(sentences), text[start:end], start, end)
        for match in hindi.WORD.finditer(data.text):
            word = match.group()
            words.append(word)
            lemma = hindi.lemma(word, ranks)
            if word in hindi.stop_words() or lemma in hindi.stop_words() or lemma not in ranks:
                continue
            if hindi.is_name(word) or hindi.is_name(lemma):
                continue
            if hindi.letters(word) > 1:
                data.words.append(VocabWord(word, lemma, hindi.POS_UNKNOWN, match.start(), match.end()))
        sentences.append(data)
    counted = features(words, len(sentences), "hi")
    f = Features(counted.avg_sentence_words, counted.rare_share,
                 sum(map(hindi.letters, words)) / len(words) if words else 0.0)
    score = difficulty_score(f, HINDI_WORD_CHARS)
    return Analysis(sentences, f, score, cefr_for(score, thresholds))


# ------------------------------------------------------------------ storage

def _store(conn, item_id: int, lang: str, analysis: Analysis) -> None:
    # Rerun safety: links go with their sentences (ON DELETE CASCADE).
    conn.execute(delete(content_sentences).where(content_sentences.c.content_item_id == item_id))
    _store_sentences(conn, item_id, lang, analysis, {})


def replace_sentences(conn, item_id: int, lang: str, analysis: Analysis) -> None:
    """Store a changed article again. A sentence that was stored before, alone or as part of a longer one, keeps that
    row and its id."""
    sentences, in_item = content_sentences.c, content_sentences.c.content_item_id == item_id
    stored = {row.id: _words(row.text) for row in conn.execute(
        select(sentences.id, sentences.text).where(in_item).order_by(sentences.position))}
    kept: dict[int, int] = {}
    for same in (str.__eq__, str.__contains__):
        for s in analysis.sentences:
            if s.position not in kept:
                row_id = next((i for i, old in stored.items() if same(old, _words(s.text))), None)
                if row_id is not None:
                    kept[s.position] = row_id
                    del stored[row_id]

    conn.execute(delete(content_vocabulary).where(content_vocabulary.c.content_item_id == item_id))
    conn.execute(delete(content_sentences).where(in_item, sentences.id.not_in(kept.values())))
    # Positions are unique per article: move the old ones out of the way first.
    conn.execute(update(content_sentences).where(in_item).values(position=-1 - sentences.position))
    _store_sentences(conn, item_id, lang, analysis, kept)


def _words(sentence: str) -> str:
    return " ".join(sentence.split())


def _store_sentences(conn, item_id: int, lang: str, analysis: Analysis, kept: dict[int, int]) -> None:
    """kept: ids of the stored rows to reuse, by new position."""
    vocab_ids = _upsert_vocabulary(conn, lang, analysis)
    for s in analysis.sentences:
        values = {"position": s.position, "text": s.text, "char_start": s.char_start, "char_end": s.char_end}
        sentence_id = kept.get(s.position)
        if sentence_id is None:
            sentence_id = conn.execute(insert(content_sentences).values(content_item_id=item_id, **values)
                                       .returning(content_sentences.c.id)).scalar_one()
        else:
            conn.execute(update(content_sentences).where(content_sentences.c.id == sentence_id).values(**values))
        _link_words(conn, item_id, sentence_id, s.words, vocab_ids)

    conn.execute(update(content_items).where(content_items.c.id == item_id).values(
        difficulty_score=analysis.difficulty, cefr_estimate=analysis.cefr_estimate, status=ContentStatus.ENRICHED,
    ))


def _upsert_vocabulary(conn, lang: str, analysis: Analysis) -> dict[tuple[str, str], int]:
    """Vocabulary item ids by (lemma, pos) for every word of the article."""
    keys = sorted({(w.lemma, w.pos) for s in analysis.sentences for w in s.words})
    if not keys:
        return {}
    ranks = frequency_ranks(lang)
    stmt = insert(vocabulary_items).values(
        [{"lang": lang, "lemma": lemma, "pos": pos, "frequency_rank": ranks.get(lemma)} for lemma, pos in keys]
    )
    stmt = stmt.on_conflict_do_update(
        index_elements=["lang", "lemma", "pos"],
        set_={"frequency_rank": stmt.excluded.frequency_rank},
    ).returning(vocabulary_items.c.id, vocabulary_items.c.lemma, vocabulary_items.c.pos)
    return {(row.lemma, row.pos): row.id for row in conn.execute(stmt)}


def _link_words(conn, item_id: int, sentence_id: int, words: list[VocabWord], vocab_ids) -> None:
    """One content_vocabulary row per occurrence, so every sentence knows all its words."""
    if words:
        conn.execute(insert(content_vocabulary), [
            {"content_item_id": item_id, "vocabulary_item_id": vocab_ids[(w.lemma, w.pos)],
             "sentence_id": sentence_id, "surface_form": w.surface,
             "char_start": w.char_start, "char_end": w.char_end}
            for w in words
        ])


def relink(engine: Engine) -> tuple[int, int]:
    """Rebuild the word links of articles that are already enriched, keeping their sentences (learners' saved words
    point at them). Returns (relinked, skipped); an article whose stored sentences differ is left as it is."""
    with engine.connect() as conn:
        items = conn.execute(
            select(content_items.c.id, content_items.c.original_lang, content_items.c.clean_text)
            .where(content_items.c.status.in_([ContentStatus.ENRICHED, ContentStatus.READY]))
            .order_by(content_items.c.id)
        ).all()
    done = skipped = 0
    for item_id, lang, text in items:
        analysis = analyze(text, lang)
        with engine.begin() as conn:
            stored = conn.execute(
                select(content_sentences.c.id, content_sentences.c.text)
                .where(content_sentences.c.content_item_id == item_id).order_by(content_sentences.c.position)
            ).all()
            if [s.text for s in stored] != [s.text for s in analysis.sentences]:
                log.warning("Relink skipped content item %s: its sentences changed", item_id)
                skipped += 1
                continue
            conn.execute(delete(content_vocabulary).where(content_vocabulary.c.content_item_id == item_id))
            vocab_ids = _upsert_vocabulary(conn, lang, analysis)
            for row, sentence in zip(stored, analysis.sentences):
                _link_words(conn, item_id, row.id, sentence.words, vocab_ids)
        done += 1
    return done, skipped


def enrich(engine: Engine, *, batch_size: int, nlp=None,
           thresholds: Sequence[float] = DEFAULT_CEFR_THRESHOLDS) -> tuple[int, int]:
    """Enrich up to batch_size INGESTED items, each in its own transaction. Returns (enriched, failed)."""
    with engine.connect() as conn:
        items = conn.execute(
            select(content_items.c.id, content_items.c.original_lang, content_items.c.clean_text)
            .where(content_items.c.status == ContentStatus.INGESTED).order_by(content_items.c.id).limit(batch_size)
        ).all()

    enriched = failed = 0
    for item_id, lang, text in items:
        try:
            analysis = analyze(text, lang, nlp, thresholds)
            with engine.begin() as conn:
                _store(conn, item_id, lang, analysis)
            enriched += 1
        except Exception:  # one bad article must not stop the batch
            log.exception("Enrich failed for content item %s", item_id)
            with engine.begin() as conn:
                conn.execute(update(content_items).where(content_items.c.id == item_id)
                             .values(status=ContentStatus.FAILED))
            failed += 1
    return enriched, failed
