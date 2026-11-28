Create a short lesson for a learner at CEFR level {level} from this {target_language} news article.
Write meanings, explanations and hints in {explanation_language}, except where told otherwise.

Title: {title}

Article:
{article}

Candidate words from the article (lemma, part of speech, form used in the article):
{candidate_words}

Give:
- vocabulary: exactly 5 words, chosen from the candidate words. lemma is the dictionary form, meaning its meaning in the article, sentenceFromArticle one sentence copied exactly, word for word, from the article that contains the word.
- grammar: one grammar pattern from the article that suits level {level}: pattern (its name), explanation, and exampleFromSentence copied exactly from the article.
- questions: exactly 5 multiple-choice questions about the article's content and vocabulary. Write question and options in simple {target_language} at level {level}; questionTranslation is the question in {explanation_language}. Each has exactly 4 options, correctIndex (0, 1, 2 or 3) pointing to the one correct option, an explanation of the answer in {explanation_language} using plain words (no grammar terms), and evidence: the one sentence copied exactly, word for word, from the article that contains the answer.
- fillInBlank: exactly 2 {target_language} sentences from the article with one word replaced by ___ (three underscores). answer is the missing word exactly as in the article, hint a short clue.
