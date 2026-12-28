package com.linguist.vocab;

import java.net.URI;

import jakarta.validation.Valid;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.linguist.auth.CurrentUser;
import com.linguist.vocab.VocabularyDtos.ReviewRequest;
import com.linguist.vocab.VocabularyDtos.ReviewResult;
import com.linguist.vocab.VocabularyDtos.SaveWordRequest;
import com.linguist.vocab.VocabularyDtos.Status;
import com.linguist.vocab.VocabularyDtos.VocabularyList;
import com.linguist.vocab.VocabularyDtos.VocabularyWord;

@RestController
@RequestMapping("/api/vocabulary")
class VocabularyController {

    private final VocabularyService vocabulary;

    VocabularyController(VocabularyService vocabulary) {
        this.vocabulary = vocabulary;
    }

    /** Save a word from an article sentence for review → 201. */
    @PostMapping
    ResponseEntity<VocabularyWord> save(CurrentUser user, @Valid @RequestBody SaveWordRequest request) {
        VocabularyWord saved = vocabulary.save(user.id(), request);
        return ResponseEntity.created(URI.create("/api/vocabulary/" + saved.id())).body(saved);
    }

    /** "I know this word": it no longer counts as new in articles → 204. */
    @PostMapping("/known")
    ResponseEntity<Void> known(CurrentUser user, @Valid @RequestBody SaveWordRequest request) {
        vocabulary.markKnown(user.id(), request);
        return ResponseEntity.noContent().build();
    }

    /** GET /api/vocabulary?status=DUE|ALL (default ALL)&lang=de (default: every language). */
    @GetMapping
    VocabularyList list(CurrentUser user, @RequestParam(defaultValue = "ALL") Status status,
                        @RequestParam(required = false) String lang) {
        return vocabulary.list(user.id(), status, lang);
    }

    /** Record a review with an SM-2 grade 0–5. */
    @PostMapping("/{id}/review")
    ReviewResult review(CurrentUser user, @PathVariable long id, @Valid @RequestBody ReviewRequest request) {
        return vocabulary.review(user.id(), id, request.grade());
    }
}
