package dev.ilionx.workshop.api.auth.controller;

import dev.ilionx.workshop.api.auth.model.request.LoginRequest;
import dev.ilionx.workshop.api.auth.model.response.LoginResponse;
import dev.ilionx.workshop.api.auth.service.AuthService;
import lombok.RequiredArgsConstructor;

import jakarta.validation.Valid;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * Authentication controller for login and token management.
 */
@RestController
@RequestMapping("/api/v1/auth")
@RequiredArgsConstructor
public class AuthController {

    private final AuthService authService;

    /**
     * Login endpoint - authenticates user and returns JWT token.
     *
     * @param loginRequest the login credentials (username and password)
     * @return LoginResponse with JWT token
     */
    @PostMapping("/login")
    public ResponseEntity<LoginResponse> login(@Valid
    @RequestBody final LoginRequest loginRequest) {
        final LoginResponse response = authService.login(loginRequest);
        return ResponseEntity.ok(response);
    }
}
