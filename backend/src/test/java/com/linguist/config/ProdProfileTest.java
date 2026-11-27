package com.linguist.config;

import static org.assertj.core.api.Assertions.assertThat;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.security.test.web.servlet.setup.SecurityMockMvcConfigurers.springSecurity;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import javax.sql.DataSource;

import org.junit.jupiter.api.Test;
import org.springframework.ai.embedding.EmbeddingModel;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.context.annotation.Import;
import org.springframework.core.env.Environment;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.web.context.WebApplicationContext;

import com.linguist.TestcontainersConfiguration;
import com.zaxxer.hikari.HikariDataSource;

/** The production profile starts (Flyway included) with its pool settings and without API docs. */
@SpringBootTest
@ActiveProfiles({"test", "prod"})
@Import(TestcontainersConfiguration.class)
class ProdProfileTest {

    @Autowired WebApplicationContext context;
    @Autowired DataSource dataSource;
    @Autowired Environment env;
    @MockitoBean EmbeddingModel embeddingModel;

    @Test
    void prodSettingsApply() throws Exception {
        HikariDataSource hikari = (HikariDataSource) dataSource;
        assertThat(hikari.getMaximumPoolSize()).isEqualTo(10);
        assertThat(hikari.getMinimumIdle()).isEqualTo(2);
        assertThat(env.getProperty("server.forward-headers-strategy")).isEqualTo("framework");
        var mvc = MockMvcBuilders.webAppContextSetup(context).apply(springSecurity()).build();
        mvc.perform(get("/v3/api-docs")).andExpect(status().isNotFound()); // API docs are off in production
        mvc.perform(get("/api/health")).andExpect(status().isOk());
    }
}
