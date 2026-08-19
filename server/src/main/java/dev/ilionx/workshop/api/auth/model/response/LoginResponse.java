package dev.ilionx.workshop.api.auth.model.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Builder.Default;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Login response model containing the JWT token.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class LoginResponse {

    private String token;

    @Default
    private String tokenType = "Bearer";

    private long expiresIn;

    private String username;
}
