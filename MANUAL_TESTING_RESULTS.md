# Password Validation Manual Testing Results

## Test Date: 2026-01-25

## Prerequisites
- Development server must be running on http://localhost:3000
- Database must be accessible

## Test Scenarios

### Test 1: Weak password (multiple violations)
**Input:** `test`
- **Expected:** 400 status with validation errors
- **Violations:** Too short, no uppercase, no number, no special character
- **Expected Error Message:** Should list all violated requirements

**Command:**
```bash
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"test1@example.com","password":"test","firstName":"Test","lastName":"User","preferredLanguage":"en"}'
```

### Test 2: Short password (less than 8 characters)
**Input:** `Ab1!`
- **Expected:** 400 status with validation error
- **Violations:** Only 4 characters (minimum is 8)
- **Expected Error Message:** "Password must be at least 8 characters long"

**Command:**
```bash
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"test2@example.com","password":"Ab1!","firstName":"Test","lastName":"User","preferredLanguage":"en"}'
```

### Test 3: No uppercase letter
**Input:** `abcd1234!`
- **Expected:** 400 status with validation error
- **Violations:** Missing uppercase letter
- **Expected Error Message:** "Password must contain at least one uppercase letter"

**Command:**
```bash
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"test3@example.com","password":"abcd1234!","firstName":"Test","lastName":"User","preferredLanguage":"en"}'
```

### Test 4: No lowercase letter
**Input:** `ABCD1234!`
- **Expected:** 400 status with validation error
- **Violations:** Missing lowercase letter
- **Expected Error Message:** "Password must contain at least one lowercase letter"

**Command:**
```bash
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"test4@example.com","password":"ABCD1234!","firstName":"Test","lastName":"User","preferredLanguage":"en"}'
```

### Test 5: No number
**Input:** `Abcdefgh!`
- **Expected:** 400 status with validation error
- **Violations:** Missing number
- **Expected Error Message:** "Password must contain at least one number"

**Command:**
```bash
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"test5@example.com","password":"Abcdefgh!","firstName":"Test","lastName":"User","preferredLanguage":"en"}'
```

### Test 6: No special character
**Input:** `Abcd1234`
- **Expected:** 400 status with validation error
- **Violations:** Missing special character
- **Expected Error Message:** "Password must contain at least one special character"

**Command:**
```bash
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"test6@example.com","password":"Abcd1234","firstName":"Test","lastName":"User","preferredLanguage":"en"}'
```

### Test 7: Strong password (should succeed)
**Input:** `Test1234!`
- **Expected:** 201 or 200 status with success response
- **Violations:** None
- **Expected Response:** Should create user and return success

**Command:**
```bash
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"test7@example.com","password":"Test1234!","firstName":"Test","lastName":"User","preferredLanguage":"en"}'
```

### Test 8: API call bypassing client (strong password)
**Input:** `MyP@ssw0rd`
- **Expected:** 201 or 200 status with success response
- **Purpose:** Verify server-side validation works even when called directly (bypassing client)
- **Violations:** None

**Command:**
```bash
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"test8@example.com","password":"MyP@ssw0rd","firstName":"Test","lastName":"User","preferredLanguage":"en"}'
```

### Test 9: API call bypassing client (weak password)
**Input:** `weak`
- **Expected:** 400 status with validation errors
- **Purpose:** Verify server-side validation PREVENTS weak passwords even when bypassing client
- **Violations:** Multiple

**Command:**
```bash
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"test9@example.com","password":"weak","firstName":"Test","lastName":"User","preferredLanguage":"en"}'
```

## Validation Checklist

- [ ] All weak password tests return 400 status
- [ ] Error messages are descriptive and list specific requirements
- [ ] Strong passwords return 200/201 status and create user
- [ ] Server-side validation cannot be bypassed by direct API calls
- [ ] No sensitive information is exposed in error messages
- [ ] Error messages are user-friendly and helpful

## Notes
- Each test should use a unique email address to avoid conflicts
- The response status for successful registration should be 200 (based on the code)
- Error messages are joined with '. ' separator
- All validation happens before checking for existing users
