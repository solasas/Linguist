package com.linguist.config;

import java.net.URI;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.HttpStatusCode;
import org.springframework.http.ResponseEntity;
import org.springframework.http.ProblemDetail;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.security.core.AuthenticationException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import org.springframework.web.context.request.WebRequest;
import org.springframework.web.servlet.mvc.method.annotation.ResponseEntityExceptionHandler;

import com.linguist.ai.AiBudgetExceededException;
import com.linguist.ai.AiFailures;
import com.linguist.ai.AiResultException;
import com.linguist.ai.AiUnavailableException;

/**
 * Single error format for the whole API: RFC 9457 ProblemDetail.
 * Framework errors (validation, bad request bodies, 405, ...) are handled by the parent class.
 * Security filter errors are forwarded here by SecurityConfig.
 */
@RestControllerAdvice
public class GlobalExceptionHandler extends ResponseEntityExceptionHandler {

    private static final Logger log = LoggerFactory.getLogger(GlobalExceptionHandler.class);

    @ExceptionHandler(ResourceNotFoundException.class)
    public ProblemDetail handleNotFound(ResourceNotFoundException ex) {
        return problem(HttpStatus.NOT_FOUND, "Resource not found", "not-found", ex.getMessage());
    }

    @ExceptionHandler(InvalidRequestException.class)
    public ProblemDetail handleInvalid(InvalidRequestException ex) {
        return problem(HttpStatus.BAD_REQUEST, "Invalid request", "invalid-request", ex.getMessage());
    }

    @ExceptionHandler(ConflictException.class)
    public ProblemDetail handleConflict(ConflictException ex) {
        return problem(HttpStatus.CONFLICT, "Conflict", "conflict", ex.getMessage());
    }

    @ExceptionHandler(UnprocessableException.class)
    public ProblemDetail handleUnprocessable(UnprocessableException ex) {
        return problem(HttpStatus.UNPROCESSABLE_CONTENT, "Unprocessable request", "unprocessable", ex.getMessage());
    }

    @ExceptionHandler(AuthenticationException.class)
    public ProblemDetail handleUnauthenticated(AuthenticationException ex) {
        return problem(HttpStatus.UNAUTHORIZED, "Unauthorized", "unauthorized",
                "A valid Supabase access token is required.");
    }

    @ExceptionHandler(AccessDeniedException.class)
    public ProblemDetail handleForbidden(AccessDeniedException ex) {
        return problem(HttpStatus.FORBIDDEN, "Forbidden", "forbidden", "You may not access this resource.");
    }

    @ExceptionHandler(AiResultException.class)
    public ProblemDetail handleAi(AiResultException ex) {
        log.warn("AI result rejected: {}", ex.getMessage());
        return problem(HttpStatus.BAD_GATEWAY, "AI service error", "ai-error",
                "The AI service returned an invalid result. Please try again.");
    }

    @ExceptionHandler(RateLimitedException.class)
    public ResponseEntity<ProblemDetail> handleRateLimited(RateLimitedException ex) {
        ProblemDetail problem = problem(HttpStatus.TOO_MANY_REQUESTS, "Too many requests", "rate-limited",
                "You're going a bit fast. Please wait " + ex.retryAfterSeconds() + " seconds and try again.");
        problem.setProperty("retryAfterSeconds", ex.retryAfterSeconds());
        return ResponseEntity.status(HttpStatus.TOO_MANY_REQUESTS)
                .header(HttpHeaders.RETRY_AFTER, String.valueOf(ex.retryAfterSeconds())).body(problem);
    }

    @ExceptionHandler(AiBudgetExceededException.class)
    public ResponseEntity<ProblemDetail> handleAiBudget(AiBudgetExceededException ex) {
        long seconds = Math.max(1, java.time.Duration.between(java.time.Instant.now(), ex.resetsAt()).toSeconds());
        ProblemDetail problem = problem(HttpStatus.TOO_MANY_REQUESTS, "Daily AI limit reached", "ai-budget",
                "You've used today's " + ex.limit() + " AI requests. They reset at midnight UTC. "
                        + "Saved words, reviews and articles you opened still work.");
        problem.setProperty("limit", ex.limit());
        problem.setProperty("resetsAt", ex.resetsAt().toString());
        return ResponseEntity.status(HttpStatus.TOO_MANY_REQUESTS)
                .header(HttpHeaders.RETRY_AFTER, String.valueOf(seconds)).body(problem);
    }

    @ExceptionHandler(AiUnavailableException.class)
    public ProblemDetail handleAiUnavailable(AiUnavailableException ex) {
        return aiUnavailable(ex);
    }

    @ExceptionHandler(Exception.class)
    public ProblemDetail handleUnexpected(Exception ex) {
        if (AiFailures.isProviderFailure(ex)) { // e.g. an embedding call outside the ai package's own handling
            return aiUnavailable(ex);
        }
        log.error("Unhandled exception", ex);
        return problem(HttpStatus.INTERNAL_SERVER_ERROR, "Internal server error", "internal",
                "An unexpected error occurred.");
    }

    private static ProblemDetail aiUnavailable(Exception ex) {
        log.warn("AI service unavailable: {}", ex.getMessage());
        return problem(HttpStatus.SERVICE_UNAVAILABLE, "AI service unavailable", "ai-unavailable",
                "The AI tutor is not available right now. Please try again in a minute.");
    }

    private static ProblemDetail problem(HttpStatus status, String title, String type, String detail) {
        ProblemDetail problem = ProblemDetail.forStatusAndDetail(status, detail);
        problem.setTitle(title);
        problem.setType(URI.create("urn:linguist:problem:" + type));
        return withRequestId(problem);
    }

    /** Adds the request id (see RequestIdFilter) so a user-reported error can be found in the logs. */
    static ProblemDetail withRequestId(ProblemDetail problem) {
        String id = RequestIdFilter.current();
        if (id != null) {
            problem.setProperty("requestId", id);
        }
        return problem;
    }

    /** Framework errors (validation, 404 routes, 413 uploads, ...) get the request id too. */
    @Override
    protected ResponseEntity<Object> createResponseEntity(Object body, HttpHeaders headers, HttpStatusCode statusCode,
                                                          WebRequest request) {
        if (body instanceof ProblemDetail problem) {
            withRequestId(problem);
        }
        return super.createResponseEntity(body, headers, statusCode, request);
    }
}
