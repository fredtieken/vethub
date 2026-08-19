package dev.ilionx.workshop.common.security;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.Keys;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;

import java.nio.charset.StandardCharsets;
import java.time.Instant;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.stereotype.Component;

/**
 * JWT Token Provider for generating and validating JWT tokens.
 */
@Slf4j
@Component
@RequiredArgsConstructor
public class JwtTokenProvider {

    @Value("${jwt.secret:your-secret-key-change-this-in-production-min-256-bits}")
    private String jwtSecret;

    @Value("${jwt.expiration:3600000}")
    private long jwtExpiration;

    /**
     * Generates a JWT token for the given authentication.
     *
     * @param authentication the authentication object
     * @return JWT token string
     */
    public String generateToken(final Authentication authentication) {
        final UserDetails userPrincipal = (UserDetails) authentication.getPrincipal();
        return generateToken(
            userPrincipal.getUsername(),
            userPrincipal.getAuthorities().stream()
                .map(GrantedAuthority::getAuthority)
                .toList()
        );
    }

    /**
     * Generates a JWT token for the given username.
     *
     * @param username the username
     * @param roles    the user roles
     * @return JWT token string
     */
    public String generateToken(final String username, final java.util.List<String> roles) {
        final Map<String, Object> claims = new HashMap<>();
        claims.put("roles", roles);

        return createToken(claims, username);
    }

    /**
     * Creates a JWT token with the given claims and subject.
     *
     * @param claims  the claims to include in the token
     * @param subject the subject (username)
     * @return JWT token string
     */
    private String createToken(final Map<String, Object> claims, final String subject) {
        final Instant now = Instant.now();
        final Instant expiryDate = now.plusMillis(jwtExpiration);

        return Jwts.builder()
            .claims(claims)
            .subject(subject)
            .issuedAt(Date.from(now))
            .expiration(Date.from(expiryDate))
            .signWith(Keys.hmacShaKeyFor(jwtSecret.getBytes(StandardCharsets.UTF_8)))
            .compact();
    }

    /**
     * Gets the username from a JWT token.
     *
     * @param token the JWT token
     * @return the username
     */
    public String getUsernameFromToken(final String token) {
        final Claims claims = getAllClaimsFromToken(token);
        return claims.getSubject();
    }

    /**
     * Gets all claims from a JWT token.
     *
     * @param token the JWT token
     * @return the claims
     */
    public Claims getAllClaimsFromToken(final String token) {
        return Jwts.parser()
            .verifyWith(Keys.hmacShaKeyFor(jwtSecret.getBytes(StandardCharsets.UTF_8)))
            .build()
            .parseSignedClaims(token)
            .getPayload();
    }

    /**
     * Checks if a JWT token is expired.
     *
     * @param token the JWT token
     * @return true if expired, false otherwise
     */
    public boolean isTokenExpired(final String token) {
        try {
            final Claims claims = getAllClaimsFromToken(token);
            final Instant expirationInstant = claims.getExpiration().toInstant();
            return expirationInstant.isBefore(Instant.now());
        } catch (final Exception ex) {
            log.warn("Error checking token expiration", ex);
            return true;
        }
    }

    /**
     * Validates a JWT token.
     *
     * @param token the JWT token
     * @return true if valid, false otherwise
     */
    public boolean validateToken(final String token) {
        try {
            Jwts.parser()
                .verifyWith(Keys.hmacShaKeyFor(jwtSecret.getBytes(StandardCharsets.UTF_8)))
                .build()
                .parseSignedClaims(token);
            return !isTokenExpired(token);
        } catch (final Exception ex) {
            log.warn("Invalid JWT token: {}", ex.getMessage());
            return false;
        }
    }
}
