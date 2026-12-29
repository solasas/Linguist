"""Predicts which words a learner will look up: `uv run linguist-pipeline train-taps`.

One example is one word of one article a learner read: did they tap it? Everything the model looks at is taken from
before that article was opened, as it would be in the app. A logistic regression is trained on the earlier 80% of the
reading and tested on the later 20%, against the rule the app uses without a model (backend KnownWords: words beyond
the learner's level are new). Both mark the same number of words; the better one catches more of the words that were
then looked up. The model becomes active in tap_models only when it is clearly better.

features() mirrors the backend's TapFeatures; both are tested against tests/fixtures/tap_features.json.
"""

import heapq
import logging
import math
import random
from collections import defaultdict
from dataclasses import asdict, dataclass
from datetime import datetime
from typing import Any

from sqlalchemy import text
from sqlalchemy.engine import Engine

from .db import tap_models

log = logging.getLogger(__name__)

# Same as the backend's KnownWords.maxKnownRank.
MAX_KNOWN_RANK = {"A1": 1_000, "A2": 2_000, "B1": 4_000, "B2": 8_000, "C1": 16_000, "C2": 32_000}
LEARNED_INTERVAL_DAYS = 21  # KnownWords.LEARNED_INTERVAL_DAYS

FEATURES = ("beyond_level", "rank_gap", "length", "verb", "adjective", "adverb", "unknown_pos", "learner_rate",
            "crowd_rate", "own_taps", "own_ignored", "saved")
UNRANKED = 100_000
LEARNER_PRIOR = 50
CROWD_PRIOR = 5

TEST_SHARE = 0.2
RIDGE = 1.0  # keeps weights small when there is little data
BOOTSTRAP_ROUNDS = 1000
# Below this the test says too little about other learners, whatever the numbers are.
MIN_TEST_LEARNERS = 20
MIN_TEST_TAPS = 300


@dataclass(frozen=True)
class Word:
    """What is known about a word when the learner opens the article. Counts are in articles (see TapFeatures)."""
    frequency_rank: int | None
    length: int
    pos: str
    learner_shown: int = 0
    learner_tapped: int = 0
    crowd_shown: int = 0
    crowd_tapped: int = 0
    own_shown: int = 0
    own_tapped: int = 0
    saved: bool = False


@dataclass(frozen=True)
class Example:
    user: Any
    level: str
    word: Word
    tapped: bool

    @property
    def rule_marks(self) -> bool:
        return self.word.frequency_rank is None or self.word.frequency_rank > MAX_KNOWN_RANK[self.level]


@dataclass(frozen=True)
class Model:
    base_rate: float
    threshold: float
    weights: dict[str, float]

    def chance(self, example: Example) -> float:
        x = features(example.word, example.level, self.base_rate)
        return _sigmoid(self.weights["bias"] + sum(self.weights[n] * v for n, v in zip(FEATURES, x)))


def features(word: Word, level: str, base_rate: float) -> list[float]:
    known = MAX_KNOWN_RANK[level]
    rank = word.frequency_rank or UNRANKED
    return [
        1.0 if rank > known else 0.0,
        math.log(rank) - math.log(known),
        min(word.length, 20) / 10,
        1.0 if word.pos == "VERB" else 0.0,
        1.0 if word.pos == "ADJ" else 0.0,
        1.0 if word.pos == "ADV" else 0.0,
        1.0 if word.pos == "X" else 0.0,
        _relative_rate(word.learner_tapped, word.learner_shown, LEARNER_PRIOR, base_rate),
        _relative_rate(word.crowd_tapped, word.crowd_shown, CROWD_PRIOR, base_rate),
        math.log1p(word.own_tapped),
        math.log1p(max(0, word.own_shown - word.own_tapped)),
        1.0 if word.saved else 0.0,
    ]


def _relative_rate(tapped: int, shown: int, prior: float, base_rate: float) -> float:
    rate = (tapped + prior * base_rate) / (max(shown, tapped) + prior)
    return _logit(min(rate, 0.999)) - _logit(base_rate)


def _logit(p: float) -> float:
    return math.log(p / (1 - p))


def _sigmoid(z: float) -> float:
    return 1 / (1 + math.exp(-z)) if z >= 0 else math.exp(z) / (1 + math.exp(z))


# --- examples from the database -------------------------------------------------------------------------------

@dataclass
class Reading:
    """One learner reading one article. words: (vocabulary item id, rank, length, pos, saved before, tapped)."""
    user: Any
    lang: str
    level: str
    start: datetime
    end: datetime
    words: list[tuple[int, int | None, int, str, bool, bool]]


def load_readings(engine: Engine) -> list[Reading]:
    """Only learners who share their taps, oldest first. Learned words are left out: the app never marks them."""
    query = text("""
        WITH readings AS (
            SELECT ss.user_id, ss.content_item_id, min(ss.seen_at) AS started, max(ss.seen_at) AS ended,
                   (array_agg(ss.cefr_level ORDER BY ss.seen_at))[1] AS level
            FROM sentences_seen ss JOIN learner_profiles p ON p.user_id = ss.user_id
            WHERE p.share_taps_since IS NOT NULL
            GROUP BY ss.user_id, ss.content_item_id
        ), words AS (
            SELECT DISTINCT ss.user_id, ss.content_item_id, cv.vocabulary_item_id
            FROM sentences_seen ss JOIN content_vocabulary cv ON cv.sentence_id = ss.sentence_id
        ), taps AS (
            SELECT DISTINCT user_id, content_item_id, vocabulary_item_id FROM word_taps
        )
        SELECT r.user_id, r.content_item_id, r.started, r.ended, r.level, vi.lang, vi.id AS item,
               vi.frequency_rank, char_length(vi.lemma) AS length, vi.pos,
               coalesce(vp.created_at < r.started, false) AS saved, t.user_id IS NOT NULL AS tapped
        FROM readings r
        JOIN words w ON w.user_id = r.user_id AND w.content_item_id = r.content_item_id
        JOIN vocabulary_items vi ON vi.id = w.vocabulary_item_id
        LEFT JOIN taps t ON t.user_id = r.user_id AND t.content_item_id = r.content_item_id
                        AND t.vocabulary_item_id = vi.id
        LEFT JOIN vocabulary_progress vp ON vp.user_id = r.user_id AND vp.vocabulary_item_id = vi.id
        WHERE NOT coalesce(vp.interval_days >= :learned
                           AND coalesce(vp.last_reviewed_at, vp.created_at) < r.started, false)
        ORDER BY r.started, r.user_id, r.content_item_id, vi.id
    """)
    readings: list[Reading] = []
    last = None
    with engine.connect() as conn:
        for row in conn.execute(query, {"learned": LEARNED_INTERVAL_DAYS}):
            key = (row.user_id, row.content_item_id)
            if key != last:
                readings.append(Reading(row.user_id, row.lang, row.level, row.started, row.ended, []))
                last = key
            readings[-1].words.append((row.item, row.frequency_rank, row.length, row.pos, row.saved, row.tapped))
    return readings


def build_examples(readings: list[Reading]) -> list[list[Example]]:
    """Examples per reading (oldest first), each with only the history from before the learner opened the article."""
    learner = defaultdict(lambda: [0, 0])  # (user, language) -> [shown, tapped]
    word = defaultdict(lambda: [0, 0])     # item -> all learners
    own = defaultdict(lambda: [0, 0])      # (user, item)
    finished: list[tuple[datetime, int, Reading]] = []  # heap by end, not yet in the counts
    result = []
    for i, reading in enumerate(readings):
        while finished and finished[0][0] < reading.start:
            _, _, past = heapq.heappop(finished)
            for item, _, _, _, _, tapped in past.words:
                for counts in (learner[past.user, past.lang], word[item], own[past.user, item]):
                    counts[0] += 1
                    counts[1] += tapped
        examples = []
        for item, rank, length, pos, saved, tapped in reading.words:
            shown_l, tapped_l = learner[reading.user, reading.lang]
            shown_w, tapped_w = word[item]
            shown_o, tapped_o = own[reading.user, item]
            examples.append(Example(reading.user, reading.level, Word(
                rank, length, pos, shown_l, tapped_l, shown_w - shown_o, tapped_w - tapped_o, shown_o, tapped_o,
                saved), tapped))
        result.append(examples)
        heapq.heappush(finished, (reading.end, i, reading))
    return result


def split_by_time(readings: list[list[Example]]) -> tuple[list[Example], list[Example]]:
    """Whole readings: the earlier ones to train, the later ones (about TEST_SHARE of the words) to test."""
    train_words = sum(map(len, readings)) * (1 - TEST_SHARE)
    train: list[Example] = []
    test: list[Example] = []
    for examples in readings:
        (test if test or len(train) >= train_words else train).extend(examples)
    return train, test


# --- training -------------------------------------------------------------------------------------------------

def train_model(examples: list[Example]) -> Model:
    """Logistic regression (Newton's method, small ridge). threshold: marks as many training words as the rule does."""
    taps = sum(e.tapped for e in examples)
    if not 0 < taps < len(examples):
        raise ValueError("training needs both tapped and untapped words")
    base_rate = taps / len(examples)
    rows = [[1.0, *features(e.word, e.level, base_rate)] for e in examples]
    size = len(FEATURES) + 1
    w = [_logit(base_rate)] + [0.0] * len(FEATURES)
    for _ in range(25):
        gradient = [-RIDGE * w[j] if j else 0.0 for j in range(size)]
        hessian = [[RIDGE if i == j and i else 0.0 for j in range(size)] for i in range(size)]
        for x, e in zip(rows, examples):
            used = [(j, v) for j, v in enumerate(x) if v]  # most inputs are 0
            p = _sigmoid(sum(w[j] * v for j, v in used))
            error, weight = e.tapped - p, p * (1 - p)
            for i, vi in used:
                gradient[i] += error * vi
                row, scaled = hessian[i], weight * vi
                for j, vj in used:
                    row[j] += scaled * vj
        step = _solve(hessian, gradient)
        w = [a + b for a, b in zip(w, step)]
        if max(map(abs, step)) < 1e-6:
            break
    model = Model(base_rate, 0.0, dict(zip(("bias", *FEATURES), w)))
    marks = sum(e.rule_marks for e in examples)
    chances = sorted((model.chance(e) for e in examples), reverse=True)
    return Model(base_rate, chances[marks - 1] if marks else 1.0, model.weights)


def _solve(a: list[list[float]], b: list[float]) -> list[float]:
    """Gaussian elimination with pivoting; a is positive definite here."""
    n = len(b)
    m = [row[:] + [b[i]] for i, row in enumerate(a)]
    for c in range(n):
        pivot = max(range(c, n), key=lambda r: abs(m[r][c]))
        m[c], m[pivot] = m[pivot], m[c]
        for r in range(c + 1, n):
            f = m[r][c] / m[c][c]
            for k in range(c, n + 1):
                m[r][k] -= f * m[c][k]
    x = [0.0] * n
    for r in reversed(range(n)):
        x[r] = (m[r][n] - sum(m[r][k] * x[k] for k in range(r + 1, n))) / m[r][r]
    return x


# --- testing the result --------------------------------------------------------------------------------------

@dataclass(frozen=True)
class Metrics:
    """Measured on reading the model never saw. "Caught" = looked-up words that were marked, with equal marks."""
    train_words: int
    train_taps: int
    test_words: int
    test_taps: int
    test_learners: int
    marks: int
    rule_caught: float
    model_caught: float
    gain: float
    gain_low: float   # 95% interval of the gain, resampling learners
    gain_high: float
    rule_precision: float   # share of marked words that were looked up
    model_precision: float
    auc: float              # chance that a tapped word scores above an untapped one; 0.5 = guessing
    log_loss: float
    base_log_loss: float    # when always predicting the average tap rate
    app_marked_share: float  # words the app would mark, at the model's threshold
    rule_marked_share: float


def evaluate(model: Model, train: list[Example], test: list[Example]) -> Metrics:
    scored = sorted(((model.chance(e), i, e) for i, e in enumerate(test)), key=lambda s: (-s[0], s[1]))
    taps = sum(e.tapped for e in test)
    marks = sum(e.rule_marks for e in test)
    per_user = defaultdict(lambda: [0, 0, 0])  # taps, caught by the rule, caught by the model
    for place, (_, _, e) in enumerate(scored):
        if e.tapped:
            counts = per_user[e.user]
            counts[0] += 1
            counts[1] += e.rule_marks
            counts[2] += place < marks
    rule_hits = sum(c[1] for c in per_user.values())
    model_hits = sum(c[2] for c in per_user.values())
    low, high = _gain_interval(list(per_user.values()))
    base = min(max(model.base_rate, 1e-9), 1 - 1e-9)
    clipped = [(min(max(p, 1e-9), 1 - 1e-9), e.tapped) for p, _, e in scored]
    return Metrics(
        train_words=len(train), train_taps=sum(e.tapped for e in train),
        test_words=len(test), test_taps=taps, test_learners=len(per_user), marks=marks,
        rule_caught=_ratio(rule_hits, taps), model_caught=_ratio(model_hits, taps),
        gain=_ratio(model_hits - rule_hits, taps), gain_low=low, gain_high=high,
        rule_precision=_ratio(rule_hits, marks), model_precision=_ratio(model_hits, marks),
        auc=_auc([(p, e.tapped) for p, _, e in scored]),
        log_loss=-_ratio(sum(math.log(p if t else 1 - p) for p, t in clipped), len(test)),
        base_log_loss=-_ratio(taps * math.log(base) + (len(test) - taps) * math.log(1 - base), len(test)),
        app_marked_share=_ratio(sum(p >= model.threshold for p, _, _ in scored), len(test)),
        rule_marked_share=_ratio(marks, len(test)),
    )


def _ratio(a: float, b: float) -> float:
    return a / b if b else 0.0


def _gain_interval(counts: list[list[int]]) -> tuple[float, float]:
    """Resamples learners, not words: words of one learner are not independent of each other."""
    if not counts:
        return 0.0, 0.0
    rng = random.Random(0)
    gains = []
    for _ in range(BOOTSTRAP_ROUNDS):
        sample = rng.choices(counts, k=len(counts))
        gains.append(_ratio(sum(c[2] - c[1] for c in sample), sum(c[0] for c in sample)))
    gains.sort()
    return gains[int(0.025 * len(gains))], gains[int(0.975 * len(gains)) - 1]


def _auc(scored: list[tuple[float, bool]]) -> float:
    ordered = sorted(scored, key=lambda s: s[0])
    positives = sum(t for _, t in ordered)
    negatives = len(ordered) - positives
    if not positives or not negatives:
        return 0.5
    rank_sum, i = 0.0, 0
    while i < len(ordered):
        j = i
        while j < len(ordered) and ordered[j][0] == ordered[i][0]:
            j += 1
        rank_sum += sum(t for _, t in ordered[i:j]) * (i + 1 + j) / 2  # ties share their average rank
        i = j
    return (rank_sum - positives * (positives + 1) / 2) / (positives * negatives)


def verdict(m: Metrics) -> tuple[bool, str]:
    """Whether the app should use the model, and why."""
    if m.test_learners < MIN_TEST_LEARNERS or m.test_taps < MIN_TEST_TAPS:
        return False, (f"not enough data: {m.test_learners} of {MIN_TEST_LEARNERS} learners and "
                       f"{m.test_taps} of {MIN_TEST_TAPS} taps in the test part")
    if m.gain_low <= 0:
        return False, "not clearly better than the rule"
    return True, "clearly better than the rule"


def report(m: Metrics, active: bool, reason: str) -> str:
    return "\n".join([
        f"Trained on {m.train_words} words ({m.train_taps} looked up); tested on {m.test_words} later words "
        f"({m.test_taps} looked up by {m.test_learners} learners).",
        f"With {m.marks} words marked, looked-up words that were marked: rule {m.rule_caught:.1%}, "
        f"model {m.model_caught:.1%} (gain {m.gain:+.1%}, 95% interval {m.gain_low:+.1%} to {m.gain_high:+.1%}).",
        f"Marked words that were looked up: rule {m.rule_precision:.1%}, model {m.model_precision:.1%}.",
        f"AUC {m.auc:.3f} (0.5 = guessing); log loss {m.log_loss:.4f} (average rate: {m.base_log_loss:.4f}).",
        f"The app would mark {m.app_marked_share:.1%} of words (rule: {m.rule_marked_share:.1%}).",
        f"{'ACTIVE: the app now uses the model' if active else 'NOT USED: the app keeps the rule'} ({reason}).",
    ])


def train_taps(engine: Engine) -> str:
    """Trains, tests and stores a model; the newest result alone decides what the app uses. Returns the report."""
    train, test = split_by_time(build_examples(load_readings(engine)))
    if not test or not 0 < sum(e.tapped for e in train) < len(train):
        with engine.begin() as conn:
            conn.execute(tap_models.update().where(tap_models.c.active).values(active=False))
        return "Not enough recorded reading to train on yet. The app keeps the rule."
    model = train_model(train)
    metrics = evaluate(model, train, test)
    active, reason = verdict(metrics)
    with engine.begin() as conn:
        conn.execute(tap_models.update().where(tap_models.c.active).values(active=False))
        conn.execute(tap_models.insert().values(
            base_rate=model.base_rate, threshold=model.threshold, weights=model.weights, active=active,
            metrics={**asdict(metrics), "verdict": reason}))
    return report(metrics, active, reason)
