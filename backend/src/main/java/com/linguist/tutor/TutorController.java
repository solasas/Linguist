package com.linguist.tutor;

import java.net.URI;
import java.util.List;

import jakarta.validation.Valid;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.linguist.auth.CurrentUser;
import com.linguist.tutor.TutorApiDtos.ConversationView;
import com.linguist.tutor.TutorApiDtos.HintView;
import com.linguist.tutor.TutorApiDtos.SimplerView;
import com.linguist.tutor.TutorApiDtos.MessageRequest;
import com.linguist.tutor.TutorApiDtos.MessageView;
import com.linguist.tutor.TutorApiDtos.StartRequest;
import com.linguist.tutor.TutorApiDtos.TurnResult;

@RestController
@RequestMapping("/api/conversations")
class TutorController {

    private final TutorService tutor;

    TutorController(TutorService tutor) {
        this.tutor = tutor;
    }

    /** Start a conversation, optionally about an article → 201. */
    @PostMapping
    ResponseEntity<ConversationView> start(CurrentUser user, @Valid @RequestBody(required = false) StartRequest request) {
        ConversationView view = tutor.start(user.id(), request == null ? null : request.contentItemId(),
                request == null ? null : request.focusCategory());
        return ResponseEntity.created(URI.create("/api/conversations/" + view.id())).body(view);
    }

    @PostMapping("/{id}/messages")
    TurnResult send(CurrentUser user, @PathVariable long id, @Valid @RequestBody MessageRequest request) {
        return tutor.send(user.id(), id, request.text());
    }

    /** "Help me answer": a possible answer to the tutor's last message (not stored in the conversation). */
    @PostMapping("/{id}/help")
    HintView help(CurrentUser user, @PathVariable long id) {
        return tutor.help(user.id(), id);
    }

    /** "Say it simpler": the tutor's last message in easier words (not stored in the conversation). */
    @PostMapping("/{id}/simpler")
    SimplerView simpler(CurrentUser user, @PathVariable long id) {
        return tutor.simpler(user.id(), id);
    }

    @GetMapping("/{id}/messages")
    List<MessageView> history(CurrentUser user, @PathVariable long id) {
        return tutor.history(user.id(), id);
    }
}
