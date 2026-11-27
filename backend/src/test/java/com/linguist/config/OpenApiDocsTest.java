package com.linguist.config;

import static org.hamcrest.Matchers.hasItem;
import static org.hamcrest.Matchers.not;
import static org.springframework.security.test.web.servlet.setup.SecurityMockMvcConfigurers.springSecurity;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import org.junit.jupiter.api.Test;
import org.springframework.ai.embedding.EmbeddingModel;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.context.annotation.Import;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.web.context.WebApplicationContext;

import com.linguist.TestcontainersConfiguration;

/** The schema the mobile app generates its models from (mobile/openapi/linguist.json). */
@SpringBootTest
@ActiveProfiles("test")
@Import(TestcontainersConfiguration.class)
class OpenApiDocsTest {

    @Autowired WebApplicationContext context;
    @MockitoBean EmbeddingModel embeddingModel;

    @Test
    void apiDocsArePublicAndDoNotExposeTheCurrentUser() throws Exception {
        MockMvcBuilders.webAppContextSetup(context).apply(springSecurity()).build().perform(get("/v3/api-docs"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.paths['/api/feed'].get.parameters[*].name").value(not(hasItem("user"))))
                .andExpect(jsonPath("$.paths['/api/feed'].get.parameters[*].name").value(hasItem("lang")))
                .andExpect(jsonPath("$.components.schemas.FeedPage").exists())
                .andExpect(jsonPath("$.components.schemas.CurrentUser").doesNotExist());
    }
}
