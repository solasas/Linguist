package com.linguist.content;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

/** A sentence of a content item; offsets point into ContentItem.cleanText. */
@Entity
@Table(name = "content_sentences")
public class ContentSentence {

    @Id
    private Long id;

    @Column(name = "content_item_id", nullable = false)
    private Long contentItemId;

    @Column(nullable = false)
    private int position;

    @Column(nullable = false)
    private String text;

    @Column(name = "char_start", nullable = false)
    private int charStart;

    @Column(name = "char_end", nullable = false)
    private int charEnd;

    protected ContentSentence() {}

    public Long getId() { return id; }
    public Long getContentItemId() { return contentItemId; }
    public int getPosition() { return position; }
    public String getText() { return text; }
    public int getCharStart() { return charStart; }
    public int getCharEnd() { return charEnd; }
}
