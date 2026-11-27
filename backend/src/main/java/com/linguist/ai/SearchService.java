package com.linguist.ai;

import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.regex.Pattern;

import org.springframework.ai.document.Document;
import org.springframework.ai.vectorstore.SearchRequest;
import org.springframework.ai.vectorstore.VectorStore;
import org.springframework.ai.vectorstore.filter.Filter;
import org.springframework.ai.vectorstore.filter.FilterExpressionBuilder;
import org.springframework.stereotype.Service;

import com.linguist.config.InvalidRequestException;

/**
 * Semantic search over the article chunks /pipeline writes to vector_store (pipeline/pipeline/embed.py).
 * PgVectorStore embeds the query with the configured EmbeddingModel, which uses the same model as the pipeline.
 */
@Service
public class SearchService {

    /** Metadata keys written by the pipeline (CHUNK_METADATA_KEYS in embed.py). */
    static final String CONTENT_ITEM_ID = "content_item_id";
    static final String LANG = "lang";
    static final String CEFR = "cefr";
    static final String POSITION = "position";
    static final String FIRST_SENTENCE_ID = "first_sentence_id";

    static final int MAX_TOP_K = 50;
    private static final Set<String> CEFR_LEVELS = Set.of("A1", "A2", "B1", "B2", "C1", "C2");
    private static final Pattern BCP47 = Pattern.compile("^[a-z]{2,3}(-[A-Za-z0-9]{2,8})*$");

    private final VectorStore vectorStore;

    public SearchService(VectorStore vectorStore) {
        this.vectorStore = vectorStore;
    }

    /**
     * Finds the topK chunks closest to the query in the given language. An empty cefrLevels list means any level.
     */
    public List<ChunkMatch> searchChunks(String query, String lang, List<String> cefrLevels, int topK) {
        if (query == null || query.isBlank()) {
            throw new InvalidRequestException("Search query must not be empty");
        }
        if (lang == null || !BCP47.matcher(lang).matches()) {
            throw new InvalidRequestException("Language must be a BCP 47 tag such as 'de', got: " + lang);
        }
        List<String> levels = cefrLevels == null ? List.of() : cefrLevels;
        if (!CEFR_LEVELS.containsAll(levels)) {
            throw new InvalidRequestException("Unknown CEFR level in " + levels);
        }
        if (topK < 1 || topK > MAX_TOP_K) {
            throw new InvalidRequestException("topK must be between 1 and " + MAX_TOP_K);
        }

        List<Document> documents = vectorStore.similaritySearch(SearchRequest.builder()
                .query(query)
                .topK(topK)
                .filterExpression(filter(lang, levels))
                .build());
        return documents == null ? List.of() : documents.stream().map(SearchService::toMatch).toList();
    }

    /** The topK chunks of one article closest to the query (context for reader explanations). */
    public List<ChunkMatch> searchArticleChunks(String query, long contentItemId, int topK) {
        if (query == null || query.isBlank()) {
            throw new InvalidRequestException("Search query must not be empty");
        }
        if (topK < 1 || topK > MAX_TOP_K) {
            throw new InvalidRequestException("topK must be between 1 and " + MAX_TOP_K);
        }
        List<Document> documents = vectorStore.similaritySearch(SearchRequest.builder()
                .query(query)
                .topK(topK)
                .filterExpression(new FilterExpressionBuilder().eq(CONTENT_ITEM_ID, contentItemId).build())
                .build());
        return documents == null ? List.of() : documents.stream().map(SearchService::toMatch).toList();
    }

    static Filter.Expression filter(String lang, List<String> cefrLevels) {
        FilterExpressionBuilder b = new FilterExpressionBuilder();
        if (cefrLevels.isEmpty()) {
            return b.eq(LANG, lang).build();
        }
        return b.and(b.eq(LANG, lang), b.in(CEFR, cefrLevels.toArray())).build();
    }

    private static ChunkMatch toMatch(Document doc) {
        Map<String, Object> meta = doc.getMetadata();
        return new ChunkMatch(
                doc.getId(),
                doc.getText(),
                number(meta, CONTENT_ITEM_ID).longValue(),
                (String) meta.get(LANG),
                (String) meta.get(CEFR),
                number(meta, POSITION).intValue(),
                number(meta, FIRST_SENTENCE_ID).longValue(),
                doc.getScore() == null ? 0.0 : doc.getScore());
    }

    private static Number number(Map<String, Object> meta, String key) {
        if (meta.get(key) instanceof Number n) {
            return n;
        }
        throw new AiResultException("vector_store chunk is missing numeric metadata '" + key + "'");
    }

    /** A matching chunk. score: similarity in [0, 1], higher is closer. */
    public record ChunkMatch(String id, String content, long contentItemId, String lang, String cefr,
                             int position, long firstSentenceId, double score) {}
}
