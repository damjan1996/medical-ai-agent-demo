# Rate Limit Integration Testing Guide

This document provides comprehensive instructions for testing the rate limiting implementation across all API endpoints.

## Prerequisites

1. Development server must be running: `npm run dev`
2. Server should be accessible at `http://localhost:3000`

## Test Scripts

Three automated test scripts have been created to verify rate limiting:

### 1. Login Endpoint Test
```bash
./test-login-rate-limit.sh
```
- **Rate Limit:** 5 requests per 15 minutes
- **Expected:** First 5 requests allowed, 6th returns 429
- **Tests:** Login endpoint at `/api/auth/login`

### 2. Register Endpoint Test
```bash
./test-register-rate-limit.sh
```
- **Rate Limit:** 3 requests per hour
- **Expected:** First 3 requests allowed, 4th returns 429
- **Tests:** Register endpoint at `/api/auth/register`

### 3. Chat Endpoint Test
```bash
./test-chat-rate-limit.sh
```
- **Rate Limit:** 20 requests per minute
- **Expected:** First 20 requests allowed, 21st returns 429
- **Tests:** Chat endpoint at `/api/chat`

## Manual Testing Steps

If automated scripts don't work, follow these manual steps:

### Step 1: Start the Development Server
```bash
npm run dev
```

Wait for the server to start (you should see "Ready on http://localhost:3000" or similar).

### Step 2: Test Login Rate Limit

Run this command 6 times in quick succession:
```bash
curl -X POST http://localhost:3000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"test@example.com","password":"wrongpassword"}'
```

**Expected Results:**
- Requests 1-5: Should return 401 (Unauthorized) or similar
- Request 6: Should return 429 (Too Many Requests)
- Response should include `retryAfter` field in JSON
- Response should include `Retry-After` header

### Step 3: Test Register Rate Limit

Run this command 4 times in quick succession (vary the email each time):
```bash
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"newuser1@example.com","password":"test123","firstName":"Test","lastName":"User"}'
```

**Expected Results:**
- Requests 1-3: Should succeed (201/200) or return validation errors
- Request 4: Should return 429 (Too Many Requests)

### Step 4: Test Chat Rate Limit

Run this command 21 times in quick succession:
```bash
curl -X POST http://localhost:3000/api/chat \
  -H "Content-Type: application/json" \
  -d '{"messages":[{"role":"user","content":"test"}],"channel":"chat","language":"en","sessionId":"test"}'
```

**Expected Results:**
- Requests 1-20: Should succeed or return authentication errors
- Request 21: Should return 429 (Too Many Requests)

### Step 5: Verify Retry-After Header

When a 429 response is returned, verify it includes:
```json
{
  "error": "Too many requests. Please try again later.",
  "retryAfter": <seconds>
}
```

And HTTP headers should include:
- `Retry-After: <seconds>`
- `X-RateLimit-Limit: <max_requests>`
- `X-RateLimit-Remaining: 0`
- `X-RateLimit-Reset: <ISO timestamp>`

### Step 6: Test Rate Limit Recovery

Wait for the rate limit window to expire:
- Login: Wait 15+ minutes
- Register: Wait 60+ minutes (or just test with a new endpoint)
- Chat: Wait 60+ seconds

Then retry the request - it should succeed again.

## Rate Limit Configuration Summary

| Endpoint | Type | Max Requests | Window | Purpose |
|----------|------|--------------|--------|---------|
| `/api/auth/login` | auth | 5 | 15 minutes | Prevent brute force |
| `/api/auth/register` | register | 3 | 1 hour | Prevent spam accounts |
| `/api/auth/resend-verification` | verification | 3 | 1 hour | Prevent email spam |
| `/api/chat` | chat | 20 | 1 minute | Prevent API abuse |

## Acceptance Criteria Checklist

- [ ] Login endpoint enforces 5 requests per 15 minutes
- [ ] Register endpoint enforces 3 requests per hour
- [ ] Resend verification enforces 3 requests per hour
- [ ] Chat endpoint enforces 20 requests per minute
- [ ] All 429 responses include `Retry-After` header
- [ ] All 429 responses include rate limit metadata in headers
- [ ] Rate limits are per-IP, not shared globally
- [ ] Legitimate usage patterns are not impacted
- [ ] TypeScript compiles without errors
- [ ] No console.log debugging statements in code

## Troubleshooting

### Server Won't Start
```bash
# Check for port conflicts
lsof -i :3000  # macOS/Linux
netstat -ano | findstr :3000  # Windows

# Kill existing process and restart
npm run dev
```

### Rate Limits Not Working
1. Check that `@upstash/ratelimit` is installed: `npm list @upstash/ratelimit`
2. Verify TypeScript compiles: `npx tsc --noEmit`
3. Check server logs for errors
4. Ensure you're testing from the same IP (rate limits are per-IP)

### False Positives (Early Rate Limiting)
- Rate limiting uses in-memory storage which persists across requests
- Restart the server to clear rate limit state: Ctrl+C, then `npm run dev`

## Security Validation

Verify the following security aspects:

1. **IP-Based Limiting**: Rate limits apply per IP address, not per user
   - Multiple users from same IP share the limit
   - Different IPs have separate limits

2. **No Information Leakage**: 429 responses don't reveal:
   - Valid vs invalid emails
   - System internals
   - User enumeration data

3. **Proper Window Implementation**:
   - Uses sliding window (not fixed window)
   - Prevents burst attacks at window boundaries

4. **Fail-Open Behavior**: If rate limiting fails (storage error):
   - Allows the request through
   - Logs error for monitoring
   - Doesn't break the application

## Code Quality Verification

Run these commands to verify code quality:

```bash
# TypeScript compilation
npx tsc --noEmit

# Build test
npm run build

# Check for debugging statements
grep -r "console.log" src/lib/rate-limit/ src/app/api/auth/ src/app/api/chat/
# Should return no results (except in error handling if NODE_ENV check exists)
```

## Notes

- This implementation uses **in-memory storage** which is suitable for single-instance deployments
- For production with multiple instances, consider using **Upstash Redis** for distributed rate limiting
- Rate limit windows are sliding windows, not fixed windows
- Rate limiting happens before any database queries or business logic to minimize resource usage
