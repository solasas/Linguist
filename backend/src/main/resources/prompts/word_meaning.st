A learner at CEFR level {level} tapped the word "{surface_form}" in this {target_language} sentence:
{sentence}

Explain the word as it is used in this sentence. Write meanings, translations and tips in {explanation_language}.
Use plain, everyday words. Never use grammar terms such as nominative, dative, separable verb or participle.

Give:
- lemma: the dictionary form of the word, in {target_language}.
- partOfSpeech: noun, verb, adjective, adverb, pronoun, preposition, conjunction, article, numeral or interjection.
- gender: masculine, feminine or neuter for nouns; null otherwise.
- meaningInContext: what the word means in this sentence, in a few words.
- otherMeanings: other common meanings of the lemma (at most 5), or an empty list.
- example: a new, simple {target_language} sentence that uses the word with the same meaning, and its translation.
- cefrLevel: the CEFR level (A1, A2, B1, B2, C1 or C2) at which learners usually learn this word.
- parts: when the lemma is built from smaller words or pieces a learner can recognise (for example a compound
  noun, or a verb with a prefix), each piece in order with its own short meaning: text is the piece exactly as
  it appears in the lemma, meaning one to three words. At most 6 pieces. An empty list when it does not split.
- sentenceTranslation: the whole sentence above, translated naturally.
- tip: one short sentence that helps remember the word, for example by connecting its pieces; null if there
  is nothing helpful to say.
