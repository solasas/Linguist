package com.linguist.vocab;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.within;

import java.nio.file.Path;
import java.util.List;
import java.util.Map;

import org.junit.jupiter.api.Test;

import tools.jackson.databind.JsonNode;
import tools.jackson.databind.json.JsonMapper;

import com.linguist.profile.CefrLevel;

/** The backend must see a word exactly as the pipeline did in training; both read the same cases. */
class TapFeaturesTest {

    static final Path CASES = Path.of("../pipeline/tests/fixtures/tap_features.json");

    @Test
    void sameInputsAndChancesAsThePipeline() {
        JsonNode file = JsonMapper.shared().readTree(CASES.toFile());
        double baseRate = file.get("base_rate").asDouble();
        Map<String, Double> weights = new java.util.HashMap<>();
        file.get("weights").properties().forEach(w -> weights.put(w.getKey(), w.getValue().asDouble()));
        var model = new TapPredictor.Model(baseRate, 0.5, weights);

        assertThat(file.get("cases")).hasSizeGreaterThan(5);
        for (JsonNode c : file.get("cases")) {
            JsonNode w = c.get("word");
            var word = new TapFeatures.Word(w.get("frequency_rank").isNull() ? null : w.get("frequency_rank").asInt(),
                    w.get("length").asInt(), w.get("pos").asString(), w.get("learner_shown").asInt(),
                    w.get("learner_tapped").asInt(), w.get("crowd_shown").asInt(), w.get("crowd_tapped").asInt(),
                    w.get("own_shown").asInt(), w.get("own_tapped").asInt(), w.get("saved").asBoolean());
            double[] features = TapFeatures.of(word, CefrLevel.valueOf(c.get("level").asString()), baseRate);
            assertThat(features).hasSameSizeAs(TapFeatures.NAMES);
            List<JsonNode> expected = List.copyOf(c.get("features").values());
            for (int i = 0; i < features.length; i++) {
                assertThat(features[i]).as(TapFeatures.NAMES.get(i)).isCloseTo(expected.get(i).asDouble(), within(1e-9));
            }
            assertThat(model.chance(features)).isCloseTo(c.get("chance").asDouble(), within(1e-9));
        }
    }
}
