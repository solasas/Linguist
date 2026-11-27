package com.linguist.progress;

import java.net.URI;

import jakarta.validation.Valid;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.linguist.auth.CurrentUser;
import com.linguist.progress.ProgressDtos.ProgressView;
import com.linguist.progress.ProgressDtos.SessionView;
import com.linguist.progress.ProgressDtos.StartSessionRequest;

@RestController
class ProgressController {

    private final ProgressService progress;

    ProgressController(ProgressService progress) {
        this.progress = progress;
    }

    /** GET /api/progress?lang=de&tzOffsetMinutes=330 */
    @GetMapping("/api/progress")
    ProgressView progress(CurrentUser user, @RequestParam String lang,
                          @RequestParam(defaultValue = "0") int tzOffsetMinutes) {
        return progress.progress(user.id(), lang, tzOffsetMinutes);
    }

    /** {"kind":"READING"|"LESSON"|"REVIEW"|"CHAT"} → 201 */
    @PostMapping("/api/sessions/start")
    ResponseEntity<SessionView> start(CurrentUser user, @Valid @RequestBody StartSessionRequest request) {
        SessionView session = progress.start(user.id(), request.kind());
        return ResponseEntity.created(URI.create("/api/sessions/" + session.id())).body(session);
    }

    @PostMapping("/api/sessions/{id}/end")
    SessionView end(CurrentUser user, @PathVariable long id) {
        return progress.end(user.id(), id);
    }
}
