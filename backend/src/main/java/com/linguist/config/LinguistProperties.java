package com.linguist.config;

import java.util.List;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;

import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.validation.annotation.Validated;

/** App settings under the "linguist" prefix that are not tied to one framework. Checked at startup. */
@Validated
@ConfigurationProperties(prefix = "linguist")
public record LinguistProperties(@NotNull @Valid Languages languages, List<String> interestSuggestions) {

    static final String BCP47 = "^[a-z]{2,3}(-[A-Za-z0-9]{2,8})*$";

    /**
     * Supported BCP 47 tags. explanation: languages for explanations and the app interface;
     * target: languages a learner can study.
     */
    public record Languages(
            @NotEmpty List<@Pattern(regexp = BCP47) String> explanation,
            @NotEmpty List<@Pattern(regexp = BCP47) String> target) {}
}
