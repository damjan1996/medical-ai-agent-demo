# API Testing Instructions for Password Validation

## Overview
This document provides instructions for testing the server-side password validation implementation.

## Prerequisites
1. Start the development server:
   ```bash
   npm run dev
   ```
2. Ensure the server is running on http://localhost:3000

## Automated Testing

### Option 1: Using the Bash Script
```bash
./test-password-validation.sh
```

This script will automatically test all scenarios and display results.

### Option 2: Using Individual curl Commands

#### Test 1: Weak password (multiple violations)
```bash
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"test1@example.com","password":"test","firstName":"Test","lastName":"User","preferredLanguage":"en"}'
```
**Expected:** 400 status with error listing multiple violations

#### Test 2: Short password
```bash
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"test2@example.com","password":"Ab1!","firstName":"Test","lastName":"User","preferredLanguage":"en"}'
```
**Expected:** 400 status with length requirement error

#### Test 3: No uppercase letter
```bash
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"test3@example.com","password":"abcd1234!","firstName":"Test","lastName":"User","preferredLanguage":"en"}'
```
**Expected:** 400 status with uppercase requirement error

#### Test 4: No lowercase letter
```bash
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"test4@example.com","password":"ABCD1234!","firstName":"Test","lastName":"User","preferredLanguage":"en"}'
```
**Expected:** 400 status with lowercase requirement error

#### Test 5: No number
```bash
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"test5@example.com","password":"Abcdefgh!","firstName":"Test","lastName":"User","preferredLanguage":"en"}'
```
**Expected:** 400 status with number requirement error

#### Test 6: No special character
```bash
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"test6@example.com","password":"Abcd1234","firstName":"Test","lastName":"User","preferredLanguage":"en"}'
```
**Expected:** 400 status with special character requirement error

#### Test 7: Strong password (success case)
```bash
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"test7@example.com","password":"Test1234!","firstName":"Test","lastName":"User","preferredLanguage":"en"}'
```
**Expected:** 200 status with success response and user creation

#### Test 8: Direct API bypass with weak password
```bash
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"test8@example.com","password":"weak","firstName":"Test","lastName":"User","preferredLanguage":"en"}'
```
**Expected:** 400 status - proves server-side validation cannot be bypassed

## Validation Function Testing (No Server Required)

Test the validation logic directly:
```bash
node ./test-validation-function.js
```

This tests the `validatePasswordStrength` function logic without requiring the API server.

## Verification Checklist

After running the tests, verify:

- [ ] ✓ Test 1 (weak password) returns 400 with multiple error messages
- [ ] ✓ Test 2 (short password) returns 400 with length error
- [ ] ✓ Test 3 (no uppercase) returns 400 with uppercase error
- [ ] ✓ Test 4 (no lowercase) returns 400 with lowercase error
- [ ] ✓ Test 5 (no number) returns 400 with number error
- [ ] ✓ Test 6 (no special char) returns 400 with special char error
- [ ] ✓ Test 7 (strong password) returns 200 and creates user
- [ ] ✓ Test 8 (API bypass) validation still works
- [ ] ✓ Error messages are descriptive and helpful
- [ ] ✓ No sensitive data exposed in error messages

## Test Results Summary

### Validation Function Tests (Completed)
✅ All 8 validation function tests passed
- Weak passwords correctly rejected with appropriate errors
- Strong passwords correctly accepted
- Error messages are descriptive and specific

### API Integration Tests (Requires Running Server)
These tests should be run when the development server is available.

## Notes

- Each test should use a unique email to avoid database conflicts
- Error messages are joined with '. ' separator for better readability
- Validation occurs before checking for existing users (prevents information leakage)
- All validation is enforced server-side and cannot be bypassed
