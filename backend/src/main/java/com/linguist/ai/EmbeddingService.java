package com.linguist.ai;

import org.springframework.ai.embedding.EmbeddingModel;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

/**
 * Embeds short query texts (search queries, learner interests). Article passages are embedded by
 * /pipeline with the same model; NVIDIA's input_type=query is set in application.properties.
 */
@Service
public class EmbeddingService {

    private final EmbeddingModel embeddingModel;
    private final String modelName;
    private final int dimensions;

    public EmbeddingService(
            EmbeddingModel embeddingModel,
            @Value("${spring.ai.openai.embedding.options.model}") String modelName,
            @Value("${linguist.ai.embedding-dimensions}") int dimensions) {
        this.embeddingModel = embeddingModel;
        this.modelName = modelName;
        this.dimensions = dimensions;
    }

    /** Embeds the text and checks the vector size; retries once on an invalid result. */
    public QueryEmbedding embedQuery(String text) {
        float[] vector = embeddingModel.embed(text);
        if (!isValid(vector)) {
            vector = embeddingModel.embed(text);
        }
        if (!isValid(vector)) {
            throw new AiResultException("Embedding has " + (vector == null ? 0 : vector.length)
                    + " dimensions, expected " + dimensions);
        }
        return new QueryEmbedding(vector, modelName);
    }

    private boolean isValid(float[] vector) {
        return vector != null && vector.length == dimensions;
    }

    public record QueryEmbedding(float[] vector, String model) {}
}
