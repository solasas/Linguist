package com.linguist.content;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.linguist.auth.CurrentUser;
import com.linguist.content.FeedDtos.FeedPage;

@RestController
class FeedController {

    private final FeedService feed;

    FeedController(FeedService feed) {
        this.feed = feed;
    }

    /** GET /api/feed?lang=de&limit=20&page=0: ranked readable articles the learner has not opened. */
    @GetMapping("/api/feed")
    FeedPage feed(CurrentUser user, @RequestParam String lang,
                  @RequestParam(defaultValue = "20") int limit, @RequestParam(defaultValue = "0") int page) {
        return feed.feed(user.id(), lang, limit, page);
    }
}
