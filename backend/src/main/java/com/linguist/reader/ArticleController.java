package com.linguist.reader;

import jakarta.validation.Valid;

import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;

import com.linguist.ai.ReaderAiDtos.ArticleSummary;
import com.linguist.ai.ReaderAiDtos.SentenceExplanation;
import com.linguist.ai.ReaderAiDtos.WordMeaning;
import com.linguist.auth.CurrentUser;
import com.linguist.reader.ReaderDtos.ArticleView;
import com.linguist.reader.ReaderDtos.EasierRequest;
import com.linguist.reader.ReaderDtos.EasierView;
import com.linguist.reader.ReaderDtos.ExplainSentenceRequest;
import com.linguist.reader.ReaderDtos.ReadingRequest;
import com.linguist.reader.ReaderDtos.WordRequest;

/** AI article reader. Explanations use the learner's explanation language and level; answers are cached. */
@RestController
@RequestMapping("/api/articles/{id}")
class ArticleController {

    private final ReaderService reader;

    ArticleController(ReaderService reader) {
        this.reader = reader;
    }

    @GetMapping
    ArticleView article(CurrentUser user, @PathVariable long id) {
        return reader.article(user.id(), id);
    }

    @PostMapping("/explain-sentence")
    SentenceExplanation explainSentence(CurrentUser user, @PathVariable long id,
                                        @Valid @RequestBody ExplainSentenceRequest request) {
        return reader.explainSentence(user.id(), id, request.sentenceId());
    }

    @PostMapping("/word")
    WordMeaning word(CurrentUser user, @PathVariable long id, @Valid @RequestBody WordRequest request) {
        return reader.word(user.id(), id, request);
    }

    /** Easier versions of up to 6 sentences marked tooHard, fitted to the words this learner knows. */
    @PostMapping("/easier")
    EasierView easier(CurrentUser user, @PathVariable long id, @Valid @RequestBody EasierRequest request) {
        return new EasierView(reader.easier(user.id(), id, request.sentenceIds()));
    }

    /** What the learner saw and tapped. Kept only if they share their taps; the answer is 204 either way. */
    @PostMapping("/reading")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    void reading(CurrentUser user, @PathVariable long id, @Valid @RequestBody ReadingRequest request) {
        reader.recordReading(user.id(), id, request);
    }

    @GetMapping("/summary")
    ArticleSummary summary(CurrentUser user, @PathVariable long id) {
        return reader.summary(user.id(), id);
    }
}
