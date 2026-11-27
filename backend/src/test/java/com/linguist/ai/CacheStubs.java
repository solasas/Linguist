package com.linguist.ai;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyMap;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.when;

import java.util.function.Supplier;

/** Test helper: an llm_cache that never hits, so unit tests see every model call. */
final class CacheStubs {

    private CacheStubs() {}

    @SuppressWarnings("unchecked")
    static LlmCacheService passThrough() {
        LlmCacheService cache = mock(LlmCacheService.class);
        when(cache.key(anyString(), anyMap())).thenReturn("key");
        when(cache.getOrCompute(anyString(), anyString(), anyString(), any(Class.class), any(Supplier.class)))
                .thenAnswer(inv -> ((Supplier<Object>) inv.getArgument(4)).get());
        return cache;
    }
}
