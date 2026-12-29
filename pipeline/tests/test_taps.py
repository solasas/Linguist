import json
import math
import random
from dataclasses import replace
from datetime import UTC, datetime, timedelta
from pathlib import Path

import pytest
from simulated_learners import add_learners
from sqlalchemy import text

from pipeline import main, taps
from pipeline.db import TAP_TABLES, check_schema, SchemaNotReadyError
from pipeline.taps import Example, Metrics, Model, Reading, Word

FIXTURE = json.loads((Path(__file__).parent / "fixtures/tap_features.json").read_text())
T0 = datetime(2026, 12, 1, tzinfo=UTC)


@pytest.fixture
def articles(db):
    """40 German articles of 5 sentences with 8 words each, from a vocabulary of 1,500 words."""
    rng = random.Random(1)
    with db.begin() as conn:
        conn.execute(text("TRUNCATE tap_models"))
        source = conn.execute(text("""INSERT INTO sources (name, feed_url, lang) VALUES ('Test', 'https://t.example/rss', 'de')
                                      RETURNING id""")).scalar_one()
        items = [conn.execute(text("""INSERT INTO vocabulary_items (lang, lemma, pos, frequency_rank)
                                      VALUES ('de', :l, :p, :r) RETURNING id"""),
                              {"l": f"wort{i}", "p": rng.choice(["NOUN", "VERB", "ADJ", "ADV"]),
                               "r": int(math.exp(rng.uniform(4, 10.5)))}).scalar_one() for i in range(1500)]
        for a in range(40):
            article = conn.execute(text("""
                INSERT INTO content_items (source_id, url, title, original_lang, clean_text, content_hash, status)
                VALUES (:s, :u, 'T', 'de', 'x', :h, 'READY') RETURNING id"""),
                {"s": source, "u": f"https://t.example/{a}", "h": f"{a:064x}"}).scalar_one()
            for p in range(5):
                sentence = conn.execute(text("""
                    INSERT INTO content_sentences (content_item_id, position, text, char_start, char_end)
                    VALUES (:a, :p, 'x', 0, 1) RETURNING id"""), {"a": article, "p": p}).scalar_one()
                for item in rng.sample(items, 8):
                    conn.execute(text("""
                        INSERT INTO content_vocabulary (content_item_id, vocabulary_item_id, sentence_id, surface_form,
                                                        char_start, char_end) VALUES (:a, :i, :s, 'x', 0, 1)"""),
                                 {"a": article, "i": item, "s": sentence})
    return db


def stored_models(engine):
    with engine.connect() as conn:
        return conn.execute(text("SELECT active, metrics, weights, threshold FROM tap_models ORDER BY id")).all()


# --- inputs ---

def test_features_match_the_cases_the_backend_is_tested_with():
    model = Model(FIXTURE["base_rate"], 0.5, FIXTURE["weights"])
    for case in FIXTURE["cases"]:
        word = Word(**case["word"])
        assert taps.features(word, case["level"], FIXTURE["base_rate"]) == pytest.approx(case["features"])
        assert model.chance(Example("u", case["level"], word, False)) == pytest.approx(case["chance"])


def test_without_history_the_rates_are_neutral():
    x = dict(zip(taps.FEATURES, taps.features(Word(100, 5, "NOUN"), "B1", 0.1)))
    assert x["learner_rate"] == x["crowd_rate"] == pytest.approx(0)
    assert x["beyond_level"] == 0 and x["rank_gap"] < 0


def reading(user, start, *words, minutes=5):
    return Reading(user, "de", "B1", T0 + timedelta(minutes=start), T0 + timedelta(minutes=start + minutes),
                   [(item, 100, 5, "NOUN", False, tapped) for item, tapped in words])


def test_history_is_only_what_happened_before_the_article_was_opened():
    first, overlapping, later = taps.build_examples([
        reading("ana", 0, (1, True), (2, False)),
        reading("ben", 3, (1, True)),               # Ana is still reading
        reading("ana", 60, (1, False), (2, False)),
    ])
    assert first[0].word == overlapping[0].word == Word(100, 5, "NOUN")
    one, two = later[0].word, later[1].word
    assert (one.learner_shown, one.learner_tapped) == (2, 1)
    assert (one.own_shown, one.own_tapped, one.crowd_shown, one.crowd_tapped) == (1, 1, 1, 1)
    assert (two.own_shown, two.own_tapped, two.crowd_shown, two.crowd_tapped) == (1, 0, 0, 0)


def test_split_keeps_readings_whole_and_tests_on_the_later_ones():
    readings = [[Example(i, "B1", Word(1, 1, "NOUN"), False)] * 10 for i in range(10)]
    train, test = taps.split_by_time(readings)
    assert {e.user for e in train} == set(range(8)) and {e.user for e in test} == {8, 9}


# --- training and testing ---

def random_examples(n, seed=0):
    """Tap chances come from known weights, so training can be checked against them."""
    rng = random.Random(seed)
    result = []
    for i in range(n):
        word = Word(rng.randint(1, 50_000), rng.randint(3, 15), rng.choice(["NOUN", "VERB"]))
        x = taps.features(word, "B1", 0.1)
        chance = 1 / (1 + math.exp(-(-3 + 1.5 * x[0] + 0.5 * x[1] + 1.0 * x[3])))
        result.append(Example(i % 40, "B1", word, rng.random() < chance))
    return result


def test_training_finds_the_weights_the_taps_came_from():
    weights = taps.train_model(random_examples(20_000)).weights
    assert weights["beyond_level"] == pytest.approx(1.5, abs=0.3)
    assert weights["rank_gap"] == pytest.approx(0.5, abs=0.1)
    assert weights["verb"] == pytest.approx(1.0, abs=0.15)


def test_threshold_marks_as_many_training_words_as_the_rule():
    examples = random_examples(5_000)
    model = taps.train_model(examples)
    marked = sum(model.chance(e) >= model.threshold for e in examples)
    assert marked == pytest.approx(sum(e.rule_marks for e in examples), abs=5)


def test_auc_counts_ties_as_half():
    assert taps._auc([(0.9, True), (0.1, False)]) == 1
    assert taps._auc([(0.5, True), (0.5, False)]) == 0.5
    assert taps._auc([(0.1, True), (0.9, False)]) == 0


def test_evaluate_compares_with_the_rule_at_equal_marks():
    rare, common = Word(40_000, 5, "NOUN"), Word(100, 5, "VERB")
    test = [Example("a", "B1", rare, False), Example("a", "B1", common, True), Example("b", "B1", common, True),
            Example("b", "B1", rare, False)]
    verbs_only = Model(0.5, 0.5, {**dict.fromkeys(("bias", *taps.FEATURES), 0.0), "verb": 3.0})
    m = taps.evaluate(verbs_only, test, test)
    assert (m.marks, m.rule_caught, m.model_caught, m.gain, m.auc) == (2, 0, 1, 1, 1)
    assert (m.gain_low, m.gain_high, m.test_learners) == (1, 1, 2)


GOOD = Metrics(1, 1, 1, 5000, 50, 1, .5, .6, .1, .05, .15, .2, .3, .8, .2, .3, .1, .1)


def test_the_model_is_used_only_with_enough_data_and_a_clear_gain():
    assert taps.verdict(GOOD)[0]
    assert not taps.verdict(replace(GOOD, gain_low=-0.01))[0]
    assert "not enough data" in taps.verdict(replace(GOOD, test_learners=19))[1]
    assert "not enough data" in taps.verdict(replace(GOOD, test_taps=299))[1]


# --- with the database ---

def test_a_model_that_beats_the_rule_becomes_active_and_replaces_the_last(articles):
    add_learners(articles, learners=60, articles_each=12)
    assert "ACTIVE" in taps.train_taps(articles)
    taps.train_taps(articles)
    models = stored_models(articles)
    assert [m.active for m in models] == [False, True]
    assert models[1].metrics["gain_low"] > 0 and models[1].metrics["auc"] > 0.7
    assert set(models[1].weights) == {"bias", *taps.FEATURES}


def test_learners_who_tap_as_the_rule_expects_leave_the_rule_in_place(articles):
    add_learners(articles, learners=60, articles_each=12, follow_rule=True)
    assert "NOT USED" in taps.train_taps(articles)
    assert [m.active for m in stored_models(articles)] == [False]


def test_learners_who_do_not_share_are_never_trained_on(articles):
    add_learners(articles, learners=5, articles_each=3, share=False)
    assert taps.load_readings(articles) == []
    assert "Not enough recorded reading" in taps.train_taps(articles)


def test_saved_words_count_from_when_they_were_saved_and_learned_words_are_left_out(articles):
    add_learners(articles, learners=1, articles_each=1)
    before = taps.load_readings(articles)[0]
    saved, learned = before.words[0][0], before.words[1][0]
    with articles.begin() as conn:
        for item, days in ((saved, 1), (learned, 21)):
            conn.execute(text("""INSERT INTO vocabulary_progress (user_id, vocabulary_item_id, interval_days, created_at)
                                 VALUES (:u, :i, :d, :t)"""),
                         {"u": before.user, "i": item, "d": days, "t": before.start - timedelta(days=1)})
    words = {w[0]: w for w in taps.load_readings(articles)[0].words}
    assert words[saved][4] is True and learned not in words
    assert len(words) == len(before.words) - 1


def test_the_command_needs_the_new_tables(empty_engine, monkeypatch):
    with pytest.raises(SchemaNotReadyError, match="word_taps"):
        check_schema(empty_engine, TAP_TABLES)
    monkeypatch.setenv("DATABASE_URL", empty_engine.url.render_as_string(hide_password=False))
    assert main.main(["train-taps"]) == 2
