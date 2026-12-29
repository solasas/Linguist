package com.linguist.reader;

import java.util.List;
import java.util.UUID;
import java.util.stream.Stream;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import com.linguist.reader.ReaderDtos.WordTap;

/** sentences_seen and word_taps: what the tap model learns from. Written only for learners who share their taps. */
@Repository
class ReadingLog {

    private final JdbcTemplate jdbc;

    ReadingLog(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    /**
     * Sentences and words that are not in the article, and words that are not vocabulary (names, stop words), are
     * skipped. A tapped word's sentence counts as seen.
     */
    @Transactional
    void record(UUID userId, long articleId, String level, List<Long> seenSentenceIds, List<WordTap> taps) {
        // Locked, so turning sharing off (which deletes the rows) cannot slip in between the check and the writes.
        boolean shares = !jdbc.queryForList("""
                SELECT 1 FROM learner_profiles WHERE user_id = ? AND share_taps_since IS NOT NULL FOR SHARE
                """, userId).isEmpty();
        if (!shares) {
            return;
        }
        Long[] seen = Stream.concat(seenSentenceIds.stream(), taps.stream().map(WordTap::sentenceId))
                .distinct().toArray(Long[]::new);
        jdbc.update("""
                INSERT INTO sentences_seen (user_id, sentence_id, content_item_id, cefr_level)
                SELECT ?, id, content_item_id, ? FROM content_sentences WHERE content_item_id = ? AND id = ANY (?)
                ON CONFLICT DO NOTHING
                """, userId, level, articleId, seen);
        for (WordTap tap : taps) {
            jdbc.update("""
                    INSERT INTO word_taps (user_id, sentence_id, vocabulary_item_id, content_item_id)
                    SELECT DISTINCT ?::uuid, sentence_id, vocabulary_item_id, content_item_id FROM content_vocabulary
                    WHERE content_item_id = ? AND sentence_id = ? AND lower(surface_form) = lower(?)
                    ON CONFLICT DO NOTHING
                    """, userId, articleId, tap.sentenceId(), tap.surfaceForm().strip());
        }
    }
}
