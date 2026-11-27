package com.linguist.vocab;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

/** One word occurrence in an article; offsets point into the sentence text (tap-to-translate). */
@Entity
@Table(name = "content_vocabulary")
public class ContentVocabulary {

    @Id
    private Long id;

    @Column(name = "content_item_id", nullable = false)
    private Long contentItemId;

    @Column(name = "vocabulary_item_id", nullable = false)
    private Long vocabularyItemId;

    @Column(name = "sentence_id", nullable = false)
    private Long sentenceId;

    @Column(name = "surface_form", nullable = false)
    private String surfaceForm;

    @Column(name = "char_start", nullable = false)
    private int charStart;

    @Column(name = "char_end", nullable = false)
    private int charEnd;

    protected ContentVocabulary() {}

    public Long getId() { return id; }
    public Long getContentItemId() { return contentItemId; }
    public Long getVocabularyItemId() { return vocabularyItemId; }
    public Long getSentenceId() { return sentenceId; }
    public String getSurfaceForm() { return surfaceForm; }
    public int getCharStart() { return charStart; }
    public int getCharEnd() { return charEnd; }
}
