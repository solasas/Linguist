import 'dart:async';

import 'package:linguist/api/export.dart';
import 'package:linguist/core/api_client.dart';
import 'package:linguist/features/reader/reader_article.dart';
import 'package:linguist/features/reader/reader_repository.dart';
import 'package:linguist/features/reader/speech.dart';

const testReaderArticle = ReaderArticle(
  id: 1,
  title: 'Bahn wird teurer',
  language: 'de',
  source: 'Tagesschau',
  cefrEstimate: 'B1',
  readingMinutes: 2,
  sentences: [
    ReaderSentence(id: 11, text: 'Die Bahn erhöht die Preise.'),
    ReaderSentence(id: 12, text: 'Viele Kunden sind verärgert.'),
    ReaderSentence(id: 13, text: 'Das Ticket wird teurer.'),
  ],
);

WordMeaning meaningOf(String surfaceForm) => WordMeaning(
      lemma: surfaceForm == 'Preise' ? 'Preis' : surfaceForm.toLowerCase(),
      partOfSpeech: 'noun',
      gender: 'masculine',
      meaningInContext: 'price',
      otherMeanings: const ['prize'],
      example: const Example(sentence: 'Der Preis ist hoch.', translation: 'The price is high.'),
      cefrLevel: 'A2',
    );

SentenceExplanation explanationOf(int sentenceId) => SentenceExplanation(
      translation: 'Translation of $sentenceId',
      explanation: 'Explanation of $sentenceId',
      keyWords: const [KeyWord(word: 'Kunden', lemma: 'Kunde', meaning: 'customers')],
      grammarNote: const GrammarNote(
          pattern: 'Plural nouns', explanation: 'Kunde → Kunden', exampleFromSentence: 'Viele Kunden'),
    );

/// In-memory reader backend that counts calls. Set [hold] to keep the next AI answer pending,
/// and the fail* flags to make a call throw once.
class FakeReaderRepository implements ReaderRepository {
  final calls = <String>[];
  final saved = <SaveWordRequest>[];
  Completer<void>? hold;
  bool failArticle = false;
  ReaderArticle articleToReturn = testReaderArticle;
  bool failWord = false;
  bool failEasier = false;
  Map<int, EasierSentence> easierById = const {};
  List<StoryVersion> storyVersions = const [];
  bool failVersions = false;
  int? saveStatus; // e.g. 409 or 422 to make saveWord fail

  Future<void> _wait() async {
    final pending = hold;
    if (pending != null) await pending.future;
  }

  ApiException _error(int status, String detail) => ApiException(status: status, title: 'Error', detail: detail);

  @override
  Future<ReaderArticle> article(int id) async {
    calls.add('article $id');
    if (failArticle) {
      failArticle = false;
      throw _error(404, 'Article $id not found');
    }
    return articleToReturn;
  }

  @override
  Future<List<StoryVersion>> versions(int id) async {
    calls.add('versions $id');
    if (failVersions) throw _error(503, 'down');
    return storyVersions;
  }

  @override
  Future<Map<int, EasierSentence>> easier(int articleId, List<int> sentenceIds) async {
    calls.add('easier ${sentenceIds.join(',')}');
    if (failEasier) throw _error(503, 'down');
    return {for (final id in sentenceIds) if (easierById[id] != null) id: easierById[id]!};
  }

  final readings = <ReadingRequest>[];
  bool failReading = false;

  @override
  Future<void> recordReading(int articleId, ReadingRequest request) async {
    if (failReading) throw _error(503, 'down');
    readings.add(request);
  }

  @override
  Future<void> knowWord(SaveWordRequest request) async => calls.add('know ${request.surfaceForm} ${request.easierKey}');

  @override
  Future<WordMeaning> word(int articleId, int sentenceId, String surfaceForm, {String? easierKey}) async {
    calls.add(['word', '$sentenceId', surfaceForm, ?easierKey].join(' '));
    await _wait();
    if (failWord) {
      failWord = false;
      throw _error(502, 'The AI service returned an invalid result. Please try again.');
    }
    return meaningOf(surfaceForm);
  }

  @override
  Future<SentenceExplanation> explainSentence(int articleId, int sentenceId) async {
    calls.add('explain $sentenceId');
    await _wait();
    return explanationOf(sentenceId);
  }

  @override
  Future<ArticleSummary> summary(int articleId) async {
    calls.add('summary $articleId');
    await _wait();
    return const ArticleSummary(summary: 'Rail fares go up.', simplifiedVersion: 'Die Bahn wird teurer.');
  }

  @override
  Future<VocabularyWord> saveWord(SaveWordRequest request) async {
    calls.add('save ${request.surfaceForm}');
    final status = saveStatus;
    if (status != null) {
      throw _error(status, status == 409 ? 'Already saved' : '"${request.surfaceForm}" is not in the vocabulary list');
    }
    saved.add(request);
    return VocabularyWord(id: saved.length, lemma: request.lemma);
  }
}

class FakeSpeech implements Speech {
  final spoken = <({String text, String language, double speed})>[];
  int stops = 0;
  bool unavailable = false; // like a device without a text-to-speech engine

  @override
  Future<void> speak(String text, {required String language, required double speed}) async {
    if (unavailable) throw Exception('PlatformException(TTS, no engine)');
    spoken.add((text: text, language: language, speed: speed));
  }

  @override
  Future<void> stop() async => stops++;
}
