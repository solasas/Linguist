package com.linguist.content;

/** Lifecycle of a content item. Stored as the enum name; /pipeline writes the same values. */
public enum ContentStatus {
    INGESTED,
    ENRICHED,
    READY,
    FAILED
}
