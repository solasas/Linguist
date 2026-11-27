package com.linguist.config;

import java.time.Instant;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

/** Public liveness check for clients; Actuator health stays available for ops. */
@RestController
class HealthController {

    private final JdbcTemplate jdbc;

    HealthController(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    record HealthResponse(String status, String database, Instant time) {}

    @GetMapping("/api/health")
    ResponseEntity<HealthResponse> health() {
        boolean dbUp;
        try {
            dbUp = Integer.valueOf(1).equals(jdbc.queryForObject("SELECT 1", Integer.class));
        } catch (RuntimeException ex) {
            dbUp = false;
        }
        HealthResponse body = new HealthResponse(dbUp ? "UP" : "DOWN", dbUp ? "UP" : "DOWN", Instant.now());
        return ResponseEntity.status(dbUp ? HttpStatus.OK : HttpStatus.SERVICE_UNAVAILABLE).body(body);
    }
}
