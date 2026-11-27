/// Display names for BCP 47 tags and CEFR levels. Data always uses the tags.
const languageNames = {'en': 'English', 'fr': 'French', 'de': 'German', 'te': 'Telugu'};

String languageName(String tag) => languageNames[tag] ?? tag;

const cefrDescriptions = {
  'A1': 'Beginner — I know a few words and phrases',
  'A2': 'Elementary — I can handle simple everyday texts',
  'B1': 'Intermediate — I follow the main points of clear texts',
  'B2': 'Upper intermediate — I read most news with some effort',
  'C1': 'Advanced — I read complex articles comfortably',
  'C2': 'Proficient — I understand virtually everything',
};

String capitalize(String s) => s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);

/// Tutor mistake categories (API enum names) as shown to the learner.
const mistakeCategoryLabels = {
  'GRAMMAR': 'Grammar',
  'VOCABULARY': 'Vocabulary',
  'SPELLING': 'Spelling',
  'WORD_ORDER': 'Word order',
  'GENDER': 'Noun gender',
  'CONJUGATION': 'Verb conjugation',
  'PREPOSITION': 'Prepositions',
  'PUNCTUATION': 'Punctuation',
  'OTHER': 'Other',
};

String mistakeCategoryLabel(String category) => mistakeCategoryLabels[category] ?? capitalize(category.toLowerCase());

/// The level the learner chose; nothing measures it yet.
String selfReportedLevel(String level) => '$level (self-reported)';
