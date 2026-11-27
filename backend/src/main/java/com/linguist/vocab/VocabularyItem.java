package com.linguist.vocab;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

/** A dictionary entry (lemma + Universal POS) produced by /pipeline. */
@Entity
@Table(name = "vocabulary_items")
public class VocabularyItem {

    @Id
    private Long id;

    @Column(nullable = false)
    private String lang;

    @Column(nullable = false)
    private String lemma;

    @Column(nullable = false)
    private String pos;

    @Column(name = "frequency_rank")
    private Integer frequencyRank;

    protected VocabularyItem() {}

    public Long getId() { return id; }
    public String getLang() { return lang; }
    public String getLemma() { return lemma; }
    public String getPos() { return pos; }
    public Integer getFrequencyRank() { return frequencyRank; }
}
