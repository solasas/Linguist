package com.linguist.lesson;

import java.net.URI;

import jakarta.validation.Valid;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

import com.linguist.auth.CurrentUser;
import com.linguist.lesson.LessonDtos.AttemptRequest;
import com.linguist.lesson.LessonDtos.AttemptResult;
import com.linguist.lesson.LessonDtos.CheckRequest;
import com.linguist.lesson.LessonDtos.LessonView;
import com.linguist.lesson.LessonDtos.QuestionCheck;
import com.linguist.vocab.VocabularyDtos.VocabularyWord;

@RestController
class LessonController {

    private final LessonService lessons;

    LessonController(LessonService lessons) {
        this.lessons = lessons;
    }

    /** The learner's lesson for the article: 200 if it already existed, 201 if it was generated now. */
    @PostMapping("/api/articles/{id}/lesson")
    ResponseEntity<LessonView> lesson(CurrentUser user, @PathVariable long id) {
        LessonService.LessonResult result = lessons.getOrGenerate(user.id(), id);
        return ResponseEntity.status(result.created() ? HttpStatus.CREATED : HttpStatus.OK).body(result.lesson());
    }

    /** Instant feedback for one multiple-choice answer. */
    @PostMapping("/api/lessons/{id}/questions/{index}/check")
    QuestionCheck check(CurrentUser user, @PathVariable long id, @PathVariable int index,
                        @Valid @RequestBody CheckRequest request) {
        return lessons.check(user.id(), id, index, request.chosenIndex());
    }

    /** Save the lesson's vocabulary card at index for review → 201. */
    @PostMapping("/api/lessons/{id}/vocabulary/{index}")
    ResponseEntity<VocabularyWord> saveWord(CurrentUser user, @PathVariable long id, @PathVariable int index) {
        VocabularyWord saved = lessons.saveWord(user.id(), id, index);
        return ResponseEntity.created(URI.create("/api/vocabulary/" + saved.id())).body(saved);
    }

    @PostMapping("/api/lessons/{id}/attempt")
    AttemptResult attempt(CurrentUser user, @PathVariable long id, @Valid @RequestBody AttemptRequest request) {
        return lessons.attempt(user.id(), id, request.answers());
    }
}
