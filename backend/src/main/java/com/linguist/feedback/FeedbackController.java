package com.linguist.feedback;

import java.net.URI;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;

import org.springframework.http.ResponseEntity;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

import com.linguist.auth.CurrentUser;

/** POST /api/feedback: stores a beta tester's feedback (read it with SQL: SELECT * FROM feedback). */
@RestController
class FeedbackController {

    enum Category { BUG, IDEA, CONTENT, OTHER }

    /** screen: where the learner was; appVersion and platform: sent by the app. */
    record FeedbackRequest(
            @NotNull Category category,
            @NotBlank @Size(max = 2000) String message,
            @Size(max = 64) String screen,
            @Size(max = 32) @Pattern(regexp = "^[0-9A-Za-z.+-]*$") String appVersion,
            @Size(max = 16) String platform) {}

    record FeedbackReceived(long id) {}

    private final JdbcTemplate jdbc;

    FeedbackController(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    @PostMapping("/api/feedback")
    ResponseEntity<FeedbackReceived> send(CurrentUser user, @Valid @RequestBody FeedbackRequest request) {
        Long id = jdbc.queryForObject("""
                INSERT INTO feedback (user_id, category, message, screen, app_version, platform)
                VALUES (?, ?, ?, ?, ?, ?) RETURNING id
                """, Long.class, user.id(), request.category().name(), request.message().strip(),
                request.screen(), request.appVersion(), request.platform());
        return ResponseEntity.created(URI.create("/api/feedback/" + id)).body(new FeedbackReceived(id));
    }
}
