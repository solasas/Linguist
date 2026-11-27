package com.linguist.content;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

/** An RSS feed, seeded by Flyway V2__seed_sources.sql. Change feeds with a new migration. */
@Entity
@Table(name = "sources")
public class Source {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String name;

    @Column(name = "feed_url", nullable = false, unique = true)
    private String feedUrl;

    @Column(nullable = false)
    private String lang;

    @Column(nullable = false)
    private boolean active;

    protected Source() {}

    public Long getId() { return id; }
    public String getName() { return name; }
    public String getFeedUrl() { return feedUrl; }
    public String getLang() { return lang; }
    public boolean isActive() { return active; }
}
