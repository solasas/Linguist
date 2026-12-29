/// Display names for BCP 47 tags and CEFR levels. Data always uses the tags.
const languageNames = {'en': 'English', 'fr': 'French', 'de': 'German', 'te': 'Telugu', 'hi': 'Hindi'};

String languageName(String tag) => languageNames[tag] ?? tag;

/// Each language's name in itself (onboarding switches).
const nativeLanguageNames = {'en': 'English', 'fr': 'Français', 'de': 'Deutsch', 'te': 'తెలుగు', 'hi': 'हिन्दी'};

String nativeLanguageName(String tag) => nativeLanguageNames[tag] ?? languageName(tag);

/// The "I can …" part of a CEFR description.
String cefrCanDo(String level) {
  final d = cefrDescriptions[level] ?? '';
  final i = d.indexOf(' — ');
  return i < 0 ? d : d.substring(i + 3);
}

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

/// The article to show before a noun ("das Haushaltsvolumen"), from the gender the backend is sure about.
/// French words that would hide it behind "l'" get un or une ("une école"). Null when unknown or not a noun.
String? articleFor(String language, String lemma, String? gender, {String? partOfSpeech}) {
  if (gender == null) return null;
  if (partOfSpeech != null && !partOfSpeech.toLowerCase().startsWith('noun')) return null;
  final g = gender.toLowerCase();
  return switch (language) {
    'de' => g.startsWith('m') ? 'der' : g.startsWith('f') ? 'die' : g.startsWith('n') ? 'das' : null,
    'fr' when RegExp('^[aeiouyhàâäæéèêëîïôöœùûü]', caseSensitive: false).hasMatch(lemma) =>
      g.startsWith('m') ? 'un' : g.startsWith('f') ? 'une' : null,
    'fr' => g.startsWith('m') ? 'le' : g.startsWith('f') ? 'la' : null,
    _ => null,
  };
}
