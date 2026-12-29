"""Made-up learners who read stored articles and tap words, to test the tap model before real learners exist.
Results on them show that the code works, not how well real learners can be predicted."""

import math
import random
import uuid
from datetime import UTC, datetime, timedelta

from sqlalchemy import text

from pipeline.taps import MAX_KNOWN_RANK, UNRANKED

LEVELS = ("A2", "B1", "B2")


def add_learners(engine, *, learners: int, articles_each: int, seed: int = 0, follow_rule: bool = False,
                 share: bool = True) -> None:
    """Each learner knows more or fewer words than their level says and taps more or less often; some words are harder
    than their frequency suggests. follow_rule: they tap exactly like the app's rule expects (nothing to learn)."""
    rng = random.Random(seed)
    with engine.begin() as conn:
        stored: dict[int, tuple[str, dict[int, list]]] = {}
        for row in conn.execute(text("""
                SELECT cv.content_item_id, ci.original_lang, cv.sentence_id, vi.id, vi.frequency_rank
                FROM content_vocabulary cv JOIN vocabulary_items vi ON vi.id = cv.vocabulary_item_id
                JOIN content_items ci ON ci.id = cv.content_item_id
                ORDER BY cv.content_item_id, cv.sentence_id, vi.id""")):
            stored.setdefault(row[0], (row[1], {}))[1].setdefault(row[2], []).append((row[3], row[4] or UNRANKED))
        by_lang: dict[str, list[int]] = {}
        for article, (lang, _) in stored.items():
            by_lang.setdefault(lang, []).append(article)
        hardness: dict[int, float] = {}
        start = datetime.now(UTC) - timedelta(days=60)
        seen, taps = [], []
        for _ in range(learners):
            user, level = str(uuid.UUID(int=rng.getrandbits(128))), rng.choice(LEVELS)
            lang = rng.choice(sorted(by_lang))
            vocabulary = math.log(MAX_KNOWN_RANK[level]) + rng.gauss(0, 0.8)
            eagerness = rng.uniform(0.1, 0.7)
            conn.execute(text("INSERT INTO users (id, email) VALUES (:id, :email)"),
                         {"id": user, "email": f"simulated-{user}@example.com"})
            conn.execute(text("""
                INSERT INTO learner_profiles (user_id, explanation_lang, interface_lang, daily_goal_minutes, share_taps_since)
                VALUES (:id, 'en', 'en', 15, CASE WHEN :share THEN now() END)"""), {"id": user, "share": share})
            looked_up: set[int] = set()
            for article in rng.sample(by_lang[lang], min(articles_each, len(by_lang[lang]))):
                opened = start + timedelta(minutes=rng.uniform(0, 59 * 24 * 60))
                for i, (sentence, words) in enumerate(stored[article][1].items()):
                    at = opened + timedelta(seconds=8 * i)
                    seen.append({"u": user, "s": sentence, "c": article, "l": level, "t": at})
                    for item, rank in dict(words).items():
                        if follow_rule:
                            chance = 0.3 if rank > MAX_KNOWN_RANK[level] else 0.0
                        else:
                            gap = math.log(rank) - vocabulary + hardness.setdefault(item, rng.gauss(0, 1.2))
                            chance = eagerness / (1 + math.exp(-2 * gap)) * (0.4 if item in looked_up else 1)
                        if rng.random() < chance:
                            looked_up.add(item)
                            taps.append({"u": user, "s": sentence, "c": article, "v": item, "t": at})
        conn.execute(text("INSERT INTO sentences_seen VALUES (:u, :s, :c, :l, :t)"), seen)
        conn.execute(text("""INSERT INTO word_taps (user_id, sentence_id, content_item_id, vocabulary_item_id, tapped_at)
                             VALUES (:u, :s, :c, :v, :t)"""), taps)
