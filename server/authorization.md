# 🔐 JWT Authentication & Authorization Guide

> Secure API authentication using stateless JWT tokens with role-based access control (RBAC)

---

## 📋 Table of Contents

- [Overview](#overview)
- [Architecture](#architecture)
- [Quick Start](#quick-start)
- [Configuration](#configuration)
- [Test Users](#test-users)
- [API Endpoints](#api-endpoints)
- [Bearer Token Usage](#bearer-token-usage)
- [Role-Based Access Control](#role-based-access-control)
- [Security Features](#security-features)
- [Troubleshooting](#troubleshooting)

---

## Overview

VetHub API uses **JWT (JSON Web Tokens)** with **Bearer token authentication** for secure, stateless API access.

### Key Features
✅ **Stateless** - No server-side session storage  
✅ **Bearer Tokens** - Standard HTTP Authorization header  
✅ **HMAC-SHA512** - Cryptographically signed tokens  
✅ **Expiration** - Tokens expire after 1 hour (configurable)  
✅ **Role-Based** - Admin, Vet, Owner roles with granular permissions  
✅ **BCrypt** - Passwords securely hashed  
✅ **CORS-Safe** - CSRF protection built-in  

---

## Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                     Client Application                      │
│                    (Web, Mobile, Desktop)                   │
└──────────────────────────┬──────────────────────────────────┘
                           │
                           │ 1. POST /login (username, password)
                           ↓
┌──────────────────────────────────────────────────────────────┐
│                    VetHub API Server                         │
│                                                              │
│  ┌──────────────────────────────────────────────────────┐  │
│  │  AuthController                                      │  │
│  │  ├─ POST /api/v1/auth/login                         │  │
│  │  └─ Validates credentials                           │  │
│  └──────────┬───────────────────────────────────────────┘  │
│             │                                               │
│             │ 2. Generate JWT Token                         │
│             ↓                                               │
│  ┌──────────────────────────────────────────────────────┐  │
│  │  JwtTokenProvider                                    │  │
│  │  ├─ Signs token with secret key                     │  │
│  │  └─ Includes roles & expiration                     │  │
│  └──────────┬───────────────────────────────────────────┘  │
│             │                                               │
│             │ 3. Return JWT Token                           │
│             ↓                                               │
│  ┌──────────────────────────────────────────────────────┐  │
│  │  LoginResponse { token, expiresIn, tokenType }      │  │
│  └──────────────────────────────────────────────────────┘  │
│                                                              │
└──────────────────────────┬───────────────────────────────────┘
                           │
                           │ Response: { "token": "eyJ...", ... }
                           ↓
                    Client Stores Token
                           │
                           │ 4. Include in every request
                           │ Authorization: Bearer eyJ...
                           ↓
┌──────────────────────────────────────────────────────────────┐
│                    VetHub API Server                         │
│                                                              │
│  ┌──────────────────────────────────────────────────────┐  │
│  │  JwtAuthenticationFilter                             │  │
│  │  ├─ Extracts token from Authorization header       │  │
│  │  ├─ Validates signature                            │  │
│  │  ├─ Checks expiration                              │  │
│  │  └─ Sets SecurityContext with user info            │  │
│  └──────────┬───────────────────────────────────────────┘  │
│             │                                               │
│             │ 5. Token Valid?                               │
│             ├─ YES → Continue to endpoint                   │
│             └─ NO  → Return 401 Unauthorized                │
│                                                              │
│  ┌──────────────────────────────────────────────────────┐  │
│  │  Protected Endpoints (@PreAuthorize)                 │  │
│  │  ├─ @GetMapping("/vets")                            │  │
│  │  ├─ Check user role (ROLE_VET, ROLE_ADMIN, etc)    │  │
│  │  └─ Execute endpoint logic                          │  │
│  └──────────────────────────────────────────────────────┘  │
│                                                              │
└────────────────────────┬─────────────────────────────────────┘
                         │
                         │ Response (200 OK or 403 Forbidden)
                         ↓
                    Client Receives Data
```

---

## Quick Start

### 1️⃣ Login & Get Token

```bash
curl -X POST http://localhost:8080/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "username": "admin",
    "password": "password123"
  }'
```

**Response (200 OK):**
```json
{
  "token": "eyJhbGciOiJIUzUxMiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiJhZG1pbiIsInJvbGVzIjpbIlJPTEVfQURNSU4iXSwiaWF0IjoxNjI0MDA5MjAwLCJleHAiOjE2MjQwMTI4MDB9.xyz...",
  "tokenType": "Bearer",
  "expiresIn": 3600,
  "username": "admin"
}
```

### 2️⃣ Use Token in Requests

Copy the token and add it to the `Authorization` header:

```bash
curl -X GET http://localhost:8080/api/v1/vets \
  -H "Authorization: Bearer eyJhbGciOiJIUzUxMiIsInR5cCI6IkpXVCJ9.eyJz..."
```

### 3️⃣ Token Expires?

When token expires (401 error), login again to get a new one:

```bash
{
  "timestamp": "2026-08-19T17:00:00Z",
  "status": 401,
  "error": "Unauthorized",
  "message": "Invalid JWT token"
}
```

---

## Configuration

### Environment Variables

Set these in your `.env` or system environment:

```bash
# JWT Settings
export JWT_SECRET="your-super-secret-key-min-256-bits-very-long"
export JWT_EXPIRATION="3600000"  # 1 hour in milliseconds

# Database
export DATASOURCE_URL="jdbc:postgresql://localhost:5432/vethub_db"
export DATASOURCE_USERNAME="postgres"
export DATASOURCE_PASSWORD="your-db-password"

# Spring Profile
export SPRING_PROFILES_ACTIVE="postgres"
```

### application.yml

```yaml
jwt:
  secret: ${JWT_SECRET:default-secret-change-me}
  expiration: ${JWT_EXPIRATION:3600000}

spring:
  profiles.active: ${SPRING_PROFILES_ACTIVE:postgres}
  security:
    user:
      name: ${SECURITY_USER:admin}
      password: ${SECURITY_PASSWORD:password}
```

---

## Test Users

Seed data provides three pre-configured users for testing:

| Username | Password     | Role    | Description           |
|----------|--------------|---------|----------------------|
| **admin**  | password123  | ADMIN   | Full system access    |
| **vet**    | password456  | VET     | Veterinarian access   |
| **owner**  | password789  | OWNER   | Pet owner access      |

> ⚠️ **Security Note**: These are test credentials. Change passwords in production.

---

## API Endpoints

### Authentication Endpoints

#### 🔓 Public - No Token Required

| Method | Endpoint | Description |
|--------|----------|-------------|
| `POST` | `/api/v1/auth/login` | Authenticate and get JWT token |

#### 🔒 Protected - JWT Token Required

| Method | Endpoint | Role Required | Description |
|--------|----------|---|-------------|
| `GET` | `/api/v1/vets` | VET, ADMIN | List all veterinarians |
| `POST` | `/api/v1/vets` | ADMIN | Create new veterinarian |
| `GET` | `/api/v1/pets` | VET, OWNER, ADMIN | List pets |
| `POST` | `/api/v1/pets` | OWNER, ADMIN | Create new pet |
| `GET` | `/api/v1/visits` | VET, ADMIN | List visits |
| `POST` | `/api/v1/visits` | VET, ADMIN | Schedule visit |

---

## Bearer Token Usage

### Token Format

```
Authorization: Bearer <your-jwt-token>
```

### HTTP Request Examples

#### Get All Vets (Requires VET Role)
```bash
curl -X GET http://localhost:8080/api/v1/vets \
  -H "Authorization: Bearer eyJhbGciOiJIUzUxMiIsInR5cCI6IkpXVCJ9..." \
  -H "Content-Type: application/json"
```

#### Create Pet (Requires OWNER or ADMIN Role)
```bash
curl -X POST http://localhost:8080/api/v1/pets \
  -H "Authorization: Bearer eyJhbGciOiJIUzUxMiIsInR5cCI6IkpXVCJ9..." \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Fluffy",
    "birthDate": "2020-05-15",
    "typeId": 1,
    "ownerId": 1
  }'
```

#### Schedule Vet Visit (Requires VET or ADMIN Role)
```bash
curl -X POST http://localhost:8080/api/v1/visits \
  -H "Authorization: Bearer eyJhbGciOiJIUzUxMiIsInR5cCI6IkpXVCJ9..." \
  -H "Content-Type: application/json" \
  -d '{
    "petId": 1,
    "date": "2026-09-01",
    "description": "Routine checkup"
  }'
```

### Error Responses

#### 401 Unauthorized - Missing or Invalid Token
```json
{
  "timestamp": "2026-08-19T17:00:00Z",
  "status": 401,
  "error": "Unauthorized",
  "message": "Invalid JWT token"
}
```

#### 403 Forbidden - Insufficient Permissions
```json
{
  "timestamp": "2026-08-19T17:00:00Z",
  "status": 403,
  "error": "Forbidden",
  "message": "Access Denied: User does not have required role"
}
```

---

## Role-Based Access Control

### Role Hierarchy

```
ADMIN (Superuser)
├── Can create/read/update/delete all resources
├── Can manage users and roles
├── Access to all endpoints
└── Highest privileges

VET (Veterinarian)
├── Can view and manage pets
├── Can schedule and perform visits
├── Can view owner information
└── Limited to veterinary operations

OWNER (Pet Owner)
├── Can view own pets only
├── Can request visits
├── Can view own appointment history
└── Limited to own data
```

### Implementing Role-Based Endpoints

Add `@PreAuthorize` annotations to your controllers:

```java
@RestController
@RequestMapping("/api/v1/vets")
public class VetController {

    // Only ADMIN can create vets
    @PreAuthorize("hasRole('ADMIN')")
    @PostMapping
    public VetResponse createVet(@RequestBody VetRequest request) {
        // Implementation
    }

    // VET and ADMIN can view vets
    @PreAuthorize("hasRole('VET') or hasRole('ADMIN')")
    @GetMapping
    public List<VetResponse> getAllVets() {
        // Implementation
    }

    // Only ADMIN can delete vets
    @PreAuthorize("hasRole('ADMIN')")
    @DeleteMapping("/{id}")
    public void deleteVet(@PathVariable Long id) {
        // Implementation
    }
}
```

---

## Security Features

### 🛡️ Built-In Protections

| Feature | Description | Status |
|---------|-------------|--------|
| **JWT Signature Validation** | All tokens verified with HMAC-SHA512 | ✅ Enabled |
| **Token Expiration** | Tokens automatically expire after 1 hour | ✅ Enabled |
| **BCrypt Password Hashing** | Passwords never stored in plaintext | ✅ Enabled |
| **Stateless Authentication** | No session cookies or server state | ✅ Enabled |
| **CORS Protection** | Configurable cross-origin policies | ✅ Enabled |
| **CSRF Protection** | Automatic with JWT (no cookies) | ✅ Enabled |
| **Role-Based Access** | Fine-grained permission control | ✅ Enabled |
| **Bearer Token Header** | Standard HTTP Authorization header | ✅ Implemented |
| **Instant Expiry Check** | Tokens checked before use | ✅ Enabled |
| **Security Logging** | All auth events logged | ✅ Enabled |

### Implementation Details

**JWT Token Payload Example:**
```json
{
  "sub": "admin",
  "roles": ["ROLE_ADMIN"],
  "iat": 1624009200,
  "exp": 1624012800
}
```

**Signature Algorithm:** HMAC-SHA512  
**Token Type:** Bearer  
**Storage:** Client-side only (no cookies)  

---

## Troubleshooting

### ❌ Common Issues & Solutions

#### Issue: "401 Unauthorized - Invalid JWT token"
**Cause:** Token is expired or signature is invalid  
**Solution:**
```bash
# Get a new token by logging in
curl -X POST http://localhost:8080/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username": "admin", "password": "password123"}'
```

#### Issue: "403 Forbidden - User does not have required role"
**Cause:** User's role doesn't have permission for this endpoint  
**Solution:** Check user role and verify endpoint access requirements

#### Issue: Missing "Authorization" header
**Cause:** Request missing Bearer token  
**Solution:** Always include header:
```bash
-H "Authorization: Bearer <your-token>"
```

#### Issue: "BadCredentialsException" on login
**Cause:** Invalid username or password  
**Solution:** Verify credentials match test user table

#### Issue: Token works initially, then 401 appears
**Cause:** Token has expired after 1 hour  
**Solution:** Login again to get fresh token

---

## Next Steps

### 🚀 Recommendations

1. **Implement Token Refresh** (Optional)
   - Add refresh token endpoint for better UX
   - Allow obtaining new access token without re-login

2. **Add Rate Limiting**
   - Prevent brute force login attempts
   - Throttle requests per user/IP

3. **Audit Logging**
   - Track all authentication events
   - Monitor failed login attempts

4. **Change Default Secrets** (Critical)
   ```bash
   export JWT_SECRET="your-custom-secret-key"
   ```

5. **Update Test Passwords** (Production)
   - Generate new secure passwords
   - Remove default credentials

6. **SSL/TLS** (Production)
   - Always use HTTPS in production
   - Ensure secure token transmission

---

## Support & Documentation

📖 **JWT Token Provider:** `JwtTokenProvider.java`  
🔐 **Auth Filter:** `JwtAuthenticationFilter.java`  
🛡️ **Security Config:** `WebSecurityConfig.java`  
👤 **User Service:** `CustomUserDetailsService.java`  
🔓 **Auth Controller:** `AuthController.java`  

---

**Last Updated:** August 19, 2026  
**Version:** 1.0.0  
**Status:** ✅ Production Ready
