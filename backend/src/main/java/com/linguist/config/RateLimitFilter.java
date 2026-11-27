package com.linguist.config;

import java.io.IOException;
import java.time.Duration;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.TimeUnit;

import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.web.filter.OncePerRequestFilter;
import org.springframework.web.servlet.HandlerExceptionResolver;

import io.github.bucket4j.Bandwidth;
import io.github.bucket4j.Bucket;
import io.github.bucket4j.ConsumptionProbe;

/**
 * Per-user rate limit (Bucket4j token bucket): {@code requestsPerMinute} requests per minute for each signed-in
 * user (JWT subject), or per client IP for anonymous calls. Runs inside the security chain after JWT
 * authentication (see SecurityConfig); health checks are exempt. Over the limit: 429 ProblemDetail with
 * Retry-After, rendered by GlobalExceptionHandler.
 * <p>
 * Buckets live in this instance's memory: with several instances each enforces its own limit.
 */
public class RateLimitFilter extends OncePerRequestFilter {

    /** Forget idle buckets once this many exist (a full bucket is the same as a new one). */
    static final int MAX_TRACKED_CLIENTS = 50_000;

    private final int requestsPerMinute;
    private final HandlerExceptionResolver resolver;
    private final Map<String, Bucket> buckets = new ConcurrentHashMap<>();

    public RateLimitFilter(int requestsPerMinute, HandlerExceptionResolver resolver) {
        this.requestsPerMinute = requestsPerMinute;
        this.resolver = resolver;
    }

    @Override
    protected boolean shouldNotFilter(HttpServletRequest request) {
        String path = request.getRequestURI();
        return path.equals("/api/health") || path.startsWith("/actuator/health");
    }

    @Override
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain chain)
            throws ServletException, IOException {
        if (buckets.size() > MAX_TRACKED_CLIENTS) {
            buckets.clear();
        }
        Bucket bucket = buckets.computeIfAbsent(clientKey(request), k -> newBucket());
        ConsumptionProbe probe = bucket.tryConsumeAndReturnRemaining(1);
        if (probe.isConsumed()) {
            response.setHeader("X-RateLimit-Remaining", String.valueOf(probe.getRemainingTokens()));
            chain.doFilter(request, response);
            return;
        }
        long seconds = Math.max(1, TimeUnit.NANOSECONDS.toSeconds(probe.getNanosToWaitForRefill()) + 1);
        resolver.resolveException(request, response, null, new RateLimitedException(seconds));
    }

    private Bucket newBucket() {
        return Bucket.builder()
                .addLimit(Bandwidth.builder().capacity(requestsPerMinute)
                        .refillGreedy(requestsPerMinute, Duration.ofMinutes(1)).build())
                .build();
    }

    static String clientKey(HttpServletRequest request) {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth != null && auth.getPrincipal() instanceof Jwt jwt && jwt.getSubject() != null) {
            return "user:" + jwt.getSubject();
        }
        return "ip:" + request.getRemoteAddr(); // behind a proxy: server.forward-headers-strategy (prod profile)
    }
}
