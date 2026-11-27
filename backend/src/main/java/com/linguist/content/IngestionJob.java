package com.linguist.content;

import java.time.Instant;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

/** One /pipeline run. Read-only for the backend. */
@Entity
@Table(name = "ingestion_jobs")
public class IngestionJob {

    @Id
    private Long id;

    @Column(name = "started_at", nullable = false)
    private Instant startedAt;

    @Column(name = "finished_at")
    private Instant finishedAt;

    @Column(nullable = false)
    private String status;

    @Column(name = "items_found", nullable = false)
    private int itemsFound;

    @Column(name = "items_added", nullable = false)
    private int itemsAdded;

    private String error;

    protected IngestionJob() {}

    public Long getId() { return id; }
    public Instant getStartedAt() { return startedAt; }
    public Instant getFinishedAt() { return finishedAt; }
    public String getStatus() { return status; }
    public int getItemsFound() { return itemsFound; }
    public int getItemsAdded() { return itemsAdded; }
    public String getError() { return error; }
}
