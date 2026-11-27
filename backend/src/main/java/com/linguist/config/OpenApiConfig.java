package com.linguist.config;

import org.springdoc.core.utils.SpringDocUtils;
import org.springframework.context.annotation.Configuration;

import com.linguist.auth.CurrentUser;

/** /v3/api-docs: CurrentUser is resolved from the JWT, not sent by clients, so it is not a parameter. */
@Configuration
public class OpenApiConfig {

    static {
        SpringDocUtils.getConfig().addRequestWrapperToIgnore(CurrentUser.class);
    }
}
