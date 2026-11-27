package com.linguist.lesson;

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
import com.linguist.lesson.LessonDtos.LessonView;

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

    @PostMapping("/api/lessons/{id}/attempt")
    AttemptResult attempt(CurrentUser user, @PathVariable long id, @Valid @RequestBody AttemptRequest request) {
        return lessons.attempt(user.id(), id, request.answers());
    }
}
