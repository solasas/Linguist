package com.linguist.content;

import java.util.UUID;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** article_views: which articles a learner has opened. The first open is kept. */
@Repository
public class ArticleViewRepository {

    private final JdbcTemplate jdbc;

    public ArticleViewRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    public void record(UUID userId, long contentItemId) {
        jdbc.update("INSERT INTO article_views (user_id, content_item_id) VALUES (?, ?) ON CONFLICT DO NOTHING",
                userId, contentItemId);
    }
}
