Explain one sentence from a {target_language} news article to a learner at CEFR level {level}.
Write the translation, the explanation, the meanings and the grammar note in {explanation_language}.

Sentence to explain:
{sentence}

Sentence before it (context only, may be empty):
{previous_sentence}

Sentence after it (context only, may be empty):
{next_sentence}

Related passages from the same article (context only, may be empty):
{context}

Give:
- translation: a natural translation of the sentence.
- explanation: what the sentence says and why it is phrased this way, in two to four short sentences suited to level {level}.
- keyWords: up to 6 words from the sentence that a {level} learner may not know. word is the form used in the sentence, lemma its dictionary form, meaning its meaning here, note anything useful (plural, register) or empty; never state the gender or article.
- grammarNote: the most useful grammar pattern in the sentence for a {level} learner, with exampleFromSentence copied exactly from the sentence; null if there is none worth explaining.
