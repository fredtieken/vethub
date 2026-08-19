package dev.ilionx.workshop.api.auth.service;

import dev.ilionx.workshop.api.auth.model.request.LoginRequest;
import dev.ilionx.workshop.api.auth.model.response.LoginResponse;
import dev.ilionx.workshop.common.security.JwtTokenProvider;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;

/**
 * Authentication service for handling login and token generation.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class AuthService {

    private final AuthenticationManager authenticationManager;
    private final JwtTokenProvider tokenProvider;

    @Value("${jwt.expiration:3600000}")
    private long jwtExpiration;

    /**
     * Authenticates user with username and password, returns JWT token.
     *
     * @param loginRequest the login request containing username and password
     * @return LoginResponse with JWT token
     */
    public LoginResponse login(final LoginRequest loginRequest) {
        final Authentication authentication = authenticationManager.authenticate(
            new UsernamePasswordAuthenticationToken(
                loginRequest.getUsername(),
                loginRequest.getPassword()
            )
        );

        SecurityContextHolder.getContext().setAuthentication(authentication);

        final String token = tokenProvider.generateToken(authentication);
        log.info("User authenticated successfully: {}", loginRequest.getUsername());

        return LoginResponse.builder()
            .token(token)
            .tokenType("Bearer")
            .expiresIn(jwtExpiration / 1000)
            .username(loginRequest.getUsername())
            .build();
    }
}
