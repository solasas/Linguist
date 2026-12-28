from pipeline import hindi
from pipeline.enrich import analyze, frequency_ranks
from pipeline.ingest import clean_title, detect_language, normalize_text

EASY = "मेरा घर बड़ा है। मेरा भाई स्कूल में है। वह किताब पढ़ता है।"
NEWS = normalize_text(
    "सरकार ने बुधवार को किसानों के लिए नई योजनाओं की घोषणा की. डॉ. सिंह ने कहा कि इन योजनाओं से गांवों को फ़ायदा होगा।\n"
    "क्या विपक्ष सहमत है? पी. चिदंबरम ने 3.5 प्रतिशत की वृद्धि पर सवाल उठाए।")


def texts(text):
    return [text[a:b] for a, b in hindi.sentence_spans(text)]


def test_sentences_end_at_danda_full_stop_and_line_breaks_but_not_after_titles_initials_or_decimals():
    assert texts(NEWS) == [
        "सरकार ने बुधवार को किसानों के लिए नई योजनाओं की घोषणा की.",
        "डॉ. सिंह ने कहा कि इन योजनाओं से गांवों को फ़ायदा होगा।".replace("फ़", normalize_text("फ़")),
        "क्या विपक्ष सहमत है?",
        "पी. चिदंबरम ने 3.5 प्रतिशत की वृद्धि पर सवाल उठाए।",
    ]
    assert texts("शीर्षक\n\nपहला वाक्य") == ["शीर्षक", "पहला वाक्य"]
    assert texts("  ") == []


def test_words_keep_their_vowel_signs():
    assert hindi.WORD.findall("किसानों की, 25 योजनाएं।") == ["किसानों", "की", "योजनाएं"]
    assert hindi.letters("किसानों") == 3


def test_lemma_undoes_regular_plurals_only_when_the_singular_is_known():
    ranks = frequency_ranks("hi")
    assert hindi.lemma("किसानों", ranks) == "किसान"
    assert hindi.lemma("योजनाओं", ranks) == "योजना"
    assert hindi.lemma("लड़कियों", ranks) == normalize_text("लड़की")
    assert hindi.lemma("सरकार", ranks) == "सरकार"
    assert hindi.lemma("किसानों", {}) == "किसानों"


def test_analyze_links_every_occurrence_with_offsets_and_skips_stop_words_and_names():
    analysis = analyze(NEWS + " रुबेल बेनापोल गए।", "hi")
    words = [(s, w) for s in analysis.sentences for w in s.words]
    lemmas = [w.lemma for _, w in words]

    assert {"सरकार", "किसान", "योजना"} <= set(lemmas)
    assert lemmas.count("योजना") == 2
    assert not {"ने", "को", "है", "की", "बेनापोल", "रुबेल"} & set(lemmas)
    assert {w.pos for _, w in words} == {"X"}
    for s, w in words:
        assert s.text[w.char_start:w.char_end] == w.surface
        assert (NEWS + " रुबेल बेनापोल गए।")[s.char_start:s.char_end] == s.text


def test_well_known_names_are_not_vocabulary_but_ordinary_words_that_are_also_names_are():
    analysis = analyze("मुख्यमंत्री योगी रविवार को बाराबंकी पहुंचे। अख़िलेश यादव ने कमल का फूल दिखाया।", "hi")
    lemmas = {w.lemma for s in analysis.sentences for w in s.words}
    assert not {"योगी", "बाराबंकी", "यादव"} & lemmas
    assert {"मुख्यमंत्री", "रविवार", "कमल", "फूल"} <= lemmas
    assert hindi.is_name(normalize_text("ख़ान")) and hindi.is_name("खान")


def test_harder_hindi_scores_higher():
    assert analyze(NEWS, "hi").difficulty > analyze(EASY, "hi").difficulty


def test_hindi_is_detected():
    assert detect_language(NEWS) == "hi"


def test_titles_escaped_twice_by_the_feed_are_readable():
    assert clean_title("&#039;कमल योजना&#039; के पैसे कब?") == "'कमल योजना' के पैसे कब?"
