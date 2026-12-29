package com.linguist.content;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.linguist.auth.CurrentUser;
import com.linguist.content.FeedDtos.FeedPage;
import com.linguist.content.FeedDtos.StoryVersionList;

@RestController
class FeedController {

    private final FeedService feed;
    private final StoryVersions stories;

    FeedController(FeedService feed, StoryVersions stories) {
        this.feed = feed;
        this.stories = stories;
    }

    /** GET /api/feed?lang=de&limit=20&page=0: ranked readable articles the learner has not opened. */
    @GetMapping("/api/feed")
    FeedPage feed(CurrentUser user, @RequestParam String lang,
                  @RequestParam(defaultValue = "20") int limit, @RequestParam(defaultValue = "0") int page) {
        return feed.feed(user.id(), lang, limit, page);
    }

    /** GET /api/articles/{id}/versions: the same story from several sources, easiest for this learner first. */
    @GetMapping("/api/articles/{id}/versions")
    StoryVersionList versions(CurrentUser user, @PathVariable long id) {
        return new StoryVersionList(stories.versions(user.id(), id));
    }
}
