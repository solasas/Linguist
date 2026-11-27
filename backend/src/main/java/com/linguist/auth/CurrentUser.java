package com.linguist.auth;

import java.util.UUID;

/**
 * The authenticated learner. Declare it as a controller method parameter: CurrentUserArgumentResolver
 * fills it from the JWT via CurrentUserService, which also creates the users row on the first request.
 */
public record CurrentUser(UUID id, String email) {}
