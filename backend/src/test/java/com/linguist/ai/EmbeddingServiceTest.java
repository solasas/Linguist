package com.linguist.ai;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import org.junit.jupiter.api.Test;
import org.springframework.ai.embedding.EmbeddingModel;

class EmbeddingServiceTest {

    private final EmbeddingModel model = mock(EmbeddingModel.class);
    private final EmbeddingService service = new EmbeddingService(model, "nvidia/test", 4);

    @Test
    void returnsVectorWithModelName() {
        when(model.embed("sport")).thenReturn(new float[] {1, 2, 3, 4});

        EmbeddingService.QueryEmbedding result = service.embedQuery("sport");

        assertThat(result.vector()).hasSize(4);
        assertThat(result.model()).isEqualTo("nvidia/test");
        verify(model, times(1)).embed("sport");
    }

    @Test
    void retriesOnceOnWrongDimensions() {
        when(model.embed("sport")).thenReturn(new float[] {1, 2}, new float[] {1, 2, 3, 4});

        assertThat(service.embedQuery("sport").vector()).hasSize(4);
        verify(model, times(2)).embed("sport");
    }

    @Test
    void failsAfterSecondInvalidResult() {
        when(model.embed("sport")).thenReturn(new float[] {1}, new float[0]);

        assertThatThrownBy(() -> service.embedQuery("sport"))
                .isInstanceOf(AiResultException.class)
                .hasMessageContaining("expected 4");
        verify(model, times(2)).embed("sport");
    }
}
