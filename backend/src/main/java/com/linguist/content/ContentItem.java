package com.linguist.content;

import java.time.Instant;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.FetchType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;

/** A news article as ingested by /pipeline. Read-only for the backend. */
@Entity
@Table(name = "content_items")
public class ContentItem {

    @Id
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "source_id")
    private Source source;

    @Column(nullable = false, unique = true)
    private String url;

    @Column(nullable = false)
    private String title;

    @Column(name = "original_lang", nullable = false)
    private String originalLang;

    @Column(name = "published_at")
    private Instant publishedAt;

    @Column(name = "clean_text", nullable = false)
    private String cleanText;

    @Column(name = "content_hash", nullable = false, unique = true, columnDefinition = "bpchar(64)")
    private String contentHash;

    @Column(name = "difficulty_score")
    private Float difficultyScore;

    @Column(name = "cefr_estimate")
    private String cefrEstimate;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private ContentStatus status;

    @Column(name = "created_at", nullable = false)
    private Instant createdAt;

    protected ContentItem() {}

    public Long getId() { return id; }
    public Source getSource() { return source; }
    public String getUrl() { return url; }
    public String getTitle() { return title; }
    public String getOriginalLang() { return originalLang; }
    public Instant getPublishedAt() { return publishedAt; }
    public String getCleanText() { return cleanText; }
    public String getContentHash() { return contentHash; }
    public Float getDifficultyScore() { return difficultyScore; }
    public String getCefrEstimate() { return cefrEstimate; }
    public ContentStatus getStatus() { return status; }
    public Instant getCreatedAt() { return createdAt; }
}
