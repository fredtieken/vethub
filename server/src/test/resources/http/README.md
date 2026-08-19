# 🧪 VetHub API Test Collection

IntelliJ IDEA built-in HTTP Client for manual API testing with JWT Bearer tokens.

## 📁 Files

- **`api-test.http`** - All API endpoints organized by resource
- **`http-client.env.json`** - Environment configuration with test users

## 🚀 Quick Start

### Step 1: Open HTTP Test File
```
File → Open → src/test/resources/http/api-test.http
```

### Step 2: Select Environment
Look at the top-right corner of the editor and select an environment:
- **dev** (Admin user)
- **staging** (Vet user)
- **owner** (Owner user)

### Step 3: Run a Request
1. Hover over any request (e.g., "Login as Admin")
2. Click the green ▶️ play button on the left
3. View response in the split panel on the right

### Step 4: Use JWT Token
- Run the login request first (request #1-3)
- Token is automatically stored globally
- Use it in subsequent requests via `{{token}}` variable

---

## 📝 How to Use the Test File

### Organization

The test file is organized into 5 main sections:

1. **Authentication** (Requests 1-3)
   - Login endpoints for each user role
   - Token is automatically captured and stored

2. **Pet Types** (Requests 4-5)
   - List and create pet types
   
3. **Specialties** (Requests 6-7)
   - List and create veterinary specialties

4. **Veterinarians** (Requests 8-10)
   - List, get, and create veterinarians

5. **Owners** (Requests 11-14)
   - List, get, create, and update pet owners

6. **Pets** (Requests 15-19)
   - Full CRUD operations for pets

7. **Visits** (Requests 20-24)
   - Full CRUD operations for veterinary visits

8. **Error Scenarios** (Requests 25-28)
   - Test error cases and role-based access control

9. **Health Check** (Requests 29-30)
   - Health and info endpoints (no auth required)

### Variables

```
{{baseUrl}}    - Base URL (http://localhost:8080)
{{token}}      - JWT Bearer token (auto-populated after login)
```

### Environment Switching

Edit `http-client.env.json` to add more environments:

```json
{
  "dev": {
    "baseUrl": "http://localhost:8080",
    "username": "admin",
    "password": "password123",
    "token": ""
  },
  "production": {
    "baseUrl": "https://api.vethub.com",
    "username": "admin",
    "password": "{{ env.PROD_PASSWORD }}",
    "token": ""
  }
}
```

---

## 🔐 Authentication Flow

### 1. Get Token (Do This First!)
```
POST {{baseUrl}}/api/v1/auth/login
{
  "username": "admin",
  "password": "password123"
}
```
✅ Response: `{ "token": "eyJ...", "expiresIn": 3600, ... }`

### 2. Copy Token
Token is automatically stored in `{{token}}` variable

### 3. Use in Other Requests
```
GET {{baseUrl}}/api/v1/vets
Authorization: Bearer {{token}}
```

### 4. Token Expires After 1 Hour
When you get a 401 error, login again to get a fresh token

---

## 👥 Test Users

| Username | Password    | Role   | Use Case |
|----------|------------|--------|----------|
| admin    | password123 | ADMIN  | Full access, system management |
| vet      | password456 | VET    | Veterinarian operations |
| owner    | password789 | OWNER  | Pet owner operations |

---

## ✅ Common Test Scenarios

### Scenario 1: Create a New Pet and Schedule a Visit

```
1. Run: Login as Admin (Request #1)
   → Copy token from response
   
2. Run: Create New Owner (Request #13)
   → Saves owner data
   
3. Run: Create New Pet (Request #17)
   → Creates pet linked to owner
   
4. Run: Create New Visit (Request #22)
   → Schedules visit for pet
```

### Scenario 2: Test Role-Based Access

```
1. Run: Login as Owner (Request #3)
   → Get owner token
   
2. Try: Create Veterinarian (Request #24)
   → Should get 403 Forbidden (owner lacks ADMIN role)
   
3. Run: Login as Admin (Request #1)
   → Get admin token
   
4. Try: Create Veterinarian (Request #10)
   → Should succeed (admin has permission)
```

### Scenario 3: Test Error Handling

```
1. Run: Missing Token (Request #25)
   → Should get 401 Unauthorized
   
2. Run: Invalid Token (Request #26)
   → Should get 401 Unauthorized
   
3. Run: Wrong Credentials (Request #27)
   → Should get 401 Unauthorized
```

---

## 🔍 Response Inspector

After running a request, view details in the response panel:

- **Status**: HTTP status code (200, 401, 403, etc.)
- **Response body**: JSON response data
- **Headers**: Response headers (content-type, etc.)
- **Timing**: Request duration in milliseconds
- **Timeline**: Network activity breakdown

### Example Response

```json
{
  "token": "eyJhbGciOiJIUzUxMiIsInR5cCI6IkpXVCJ9...",
  "tokenType": "Bearer",
  "expiresIn": 3600,
  "username": "admin"
}
```

---

## 🚨 Troubleshooting

### Issue: "401 Unauthorized"
**Cause**: Invalid or expired token  
**Solution**: Run login request again to get fresh token

### Issue: "403 Forbidden"
**Cause**: User role doesn't have permission  
**Solution**: Try with higher-privileged user (admin has all permissions)

### Issue: "404 Not Found"
**Cause**: Resource doesn't exist (wrong ID)  
**Solution**: List resources first to get valid IDs

### Issue: Variable "{{token}}" shows as literal text
**Cause**: Environment not selected  
**Solution**: Select environment from dropdown in top-right

### Issue: "Connection refused"
**Cause**: Application not running  
**Solution**: Start the application with `./gradlew bootRun`

---

## 💡 Pro Tips

### Save Responses to File
Right-click response → Save response body

### Compare Requests
Open two test files side-by-side to compare requests

### Custom Scripts
Add JavaScript for advanced validation:
```
> {%
if (response.status === 200) {
  client.global.set("petId", response.body.id);
  console.log("✅ Pet created with ID: " + response.body.id);
}
%}
```

### Request History
IntelliJ keeps request history - view via **Tools → HTTP Client → Show History**

---

## 🔗 Related Files

- **AuthController**: `src/main/java/dev/ilionx/workshop/api/auth/controller/`
- **JWT Provider**: `src/main/java/dev/ilionx/workshop/common/security/`
- **Authorization Guide**: `authorization.md`

---

## 📚 Documentation

For detailed API documentation, see `authorization.md` in the project root.

---

**Happy Testing! 🚀**
