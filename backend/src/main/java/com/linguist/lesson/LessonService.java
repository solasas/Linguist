package com.linguist.lesson;

import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;
import java.util.stream.IntStream;

import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.linguist.ai.ExplainService.Learner;
import com.linguist.ai.LessonDtos.Lesson;
import com.linguist.ai.LessonDtos.Question;
import com.linguist.ai.LessonDtos.VocabItem;
import com.linguist.ai.LessonGenerator;
import com.linguist.ai.LessonGenerator.CandidateWord;
import com.linguist.ai.LessonGenerator.GeneratedLesson;
import com.linguist.config.ResourceNotFoundException;
import com.linguist.content.ContentItem;
import com.linguist.content.ContentSentence;
import com.linguist.content.ContentSentenceRepository;
import com.linguist.lesson.LessonDtos.AttemptResult;
import com.linguist.lesson.LessonDtos.Answers;
import com.linguist.lesson.LessonDtos.FillBlankView;
import com.linguist.lesson.LessonDtos.LessonView;
import com.linguist.lesson.LessonDtos.QuestionCheck;
import com.linguist.lesson.LessonDtos.QuestionView;
import com.linguist.lesson.LessonGrader.Grade;
import com.linguist.profile.CefrLevel;
import com.linguist.reader.ReaderService;
import com.linguist.vocab.ContentVocabularyRepository;
import com.linguist.vocab.VocabularyDtos.VocabularyWord;
import com.linguist.vocab.VocabularyService;

/** One lesson per learner and article, generated on first request; attempts are graded in plain Java. */
@Service
public class LessonService {

    private final LessonRepository lessons;
    private final LessonAttemptRepository attempts;
    private final ReaderService reader;
    private final ContentSentenceRepository sentences;
    private final ContentVocabularyRepository vocabulary;
    private final LessonGenerator generator;
    private final VocabularyService vocabularyService;

    public LessonService(LessonRepository lessons, LessonAttemptRepository attempts, ReaderService reader,
                         ContentSentenceRepository sentences, ContentVocabularyRepository vocabulary,
                         LessonGenerator generator, VocabularyService vocabularyService) {
        this.vocabularyService = vocabularyService;
        this.lessons = lessons;
        this.attempts = attempts;
        this.reader = reader;
        this.sentences = sentences;
        this.vocabulary = vocabulary;
        this.generator = generator;
    }

    public record LessonResult(LessonView lesson, boolean created) {}

    /** The learner's lesson for this article, generating it the first time. */
    public LessonResult getOrGenerate(UUID userId, long articleId) {
        var existing = lessons.findByUserIdAndContentItemId(userId, articleId);
        if (existing.isPresent()) {
            return new LessonResult(view(existing.get()), false);
        }
        ContentItem article = reader.readable(articleId);
        Learner learner = reader.learner(userId, article);
        GeneratedLesson generated = generate(article, learner);
        try {
            LessonEntity saved = lessons.saveAndFlush(new LessonEntity(userId, articleId, article.getOriginalLang(),
                    learner.level(), generated.lesson(), generated.model()));
            return new LessonResult(view(saved), true);
        } catch (DataIntegrityViolationException ex) { // a parallel request stored one first
            return new LessonResult(view(lessons.findByUserIdAndContentItemId(userId, articleId).orElseThrow()), false);
        }
    }

    /** Picks up to 15 candidate words that fit the learner's level and asks the model for the lesson. */
    public GeneratedLesson generate(ContentItem article, Learner learner) {
        List<LessonWords.Word> words = vocabulary.findArticleWords(article.getId()).stream()
                .map(w -> new LessonWords.Word(w.getLemma(), w.getPos(), w.getSurfaceForm(), w.getFrequencyRank()))
                .toList();
        List<CandidateWord> candidates = LessonWords.pick(words, CefrLevel.valueOf(learner.level()),
                        LessonWords.MAX_CANDIDATES).stream()
                .map(w -> new CandidateWord(w.lemma(), w.pos(), w.surfaceForm())).toList();
        String text = sentences.findByContentItemIdOrderByPositionAsc(article.getId()).stream()
                .map(ContentSentence::getText).collect(Collectors.joining(" "));
        return generator.generate(new LessonGenerator.LessonInput(article.getOriginalLang(),
                learner.explanationLanguage(), learner.level(), article.getTitle(), text, candidates));
    }

    /** Grades the answers, stores the attempt and returns per-item results. 404 for another learner's lesson. */
    @Transactional
    public AttemptResult attempt(UUID userId, long lessonId, Answers answers) {
        LessonEntity lesson = owned(userId, lessonId);
        Grade grade = LessonGrader.grade(lesson.getPayload(), answers);
        LessonAttempt saved = attempts.saveAndFlush(new LessonAttempt(lessonId, userId, answers, (float) grade.score()));
        return new AttemptResult(saved.getId(), lessonId, grade.score(), grade.correct(), grade.total(),
                grade.questions(), grade.fillInBlank(), saved.getCompletedAt());
    }

    /** Whether chosenIndex answers question index correctly, with the explanation. 404 if no such question. */
    @Transactional(readOnly = true)
    public QuestionCheck check(UUID userId, long lessonId, int index, int chosenIndex) {
        Lesson lesson = owned(userId, lessonId).getPayload();
        if (index < 0 || index >= lesson.questions().size()) {
            throw new ResourceNotFoundException("Question " + index + " not found in lesson " + lessonId);
        }
        Question q = lesson.questions().get(index);
        return new QuestionCheck(index, chosenIndex, q.correctIndex() == chosenIndex, q.correctIndex(), q.explanation(),
                q.evidence());
    }

    /** Saves the vocabulary card at index to the learner's review deck (with the card's meaning). */
    public VocabularyWord saveWord(UUID userId, long lessonId, int index) {
        LessonEntity lesson = owned(userId, lessonId);
        List<VocabItem> items = lesson.getPayload().vocabulary();
        if (index < 0 || index >= items.size()) {
            throw new ResourceNotFoundException("Vocabulary item " + index + " not found in lesson " + lessonId);
        }
        VocabItem item = items.get(index);
        return vocabularyService.saveFromLesson(userId, lesson.getContentItemId(), item.lemma(),
                item.sentenceFromArticle(), item.meaning(), lesson.getModel());
    }

    private LessonEntity owned(UUID userId, long lessonId) {
        return lessons.findByIdAndUserId(lessonId, userId)
                .orElseThrow(() -> new ResourceNotFoundException("Lesson " + lessonId + " not found"));
    }

    static LessonView view(LessonEntity e) {
        Lesson l = e.getPayload();
        return new LessonView(e.getId(), e.getContentItemId(), e.getTargetLang(), e.getCefrLevel(),
                l.vocabulary(), l.grammar(),
                IntStream.range(0, l.questions().size())
                        .mapToObj(i -> new QuestionView(i, l.questions().get(i).question(),
                                l.questions().get(i).questionTranslation(), l.questions().get(i).options()))
                        .toList(),
                IntStream.range(0, l.fillInBlank().size())
                        .mapToObj(i -> new FillBlankView(i, l.fillInBlank().get(i).sentenceWithBlank(),
                                l.fillInBlank().get(i).hint()))
                        .toList(),
                e.getModel(), e.getCreatedAt());
    }
}
