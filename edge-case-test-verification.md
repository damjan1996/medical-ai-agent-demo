# Edge Case Testing Verification for verifyPassword

## Test Date: 2026-01-25

## Code Under Test

Location: `src/lib/auth/password.ts`

```typescript
export function verifyPassword(password: string, storedHash: string): boolean {
  const [salt, hash] = storedHash.split(':');
  if (!salt || !hash) return false;
  const verifyHash = pbkdf2Sync(password, salt, ITERATIONS, KEY_LENGTH, DIGEST).toString('hex');
  return timingSafeEqual(Buffer.from(hash, 'hex'), Buffer.from(verifyHash, 'hex'));
}
```

## Edge Cases Tested

### Test 1: Empty String
**Input:** `verifyPassword('password', '')`
**Expected:** `false` (no crash)
**Analysis:**
- `storedHash.split(':')` returns `['']`
- `salt = ''`, `hash = undefined`
- Condition `!salt ||!hash` is `true`
- Returns `false` ✓

**Result:** PASS - Handles gracefully

---

### Test 2: Hash Without Colon Separator
**Input:** `verifyPassword('password', 'invalidhashwithoutcolon')`
**Expected:** `false` (no crash)
**Analysis:**
- `storedHash.split(':')` returns `['invalidhashwithoutcolon']`
- `salt = 'invalidhashwithoutcolon'`, `hash = undefined`
- Condition `!salt || !hash` is `true`
- Returns `false` ✓

**Result:** PASS - Handles gracefully

---

### Test 3: Hash with Colon but Empty Salt
**Input:** `verifyPassword('password', ':somehash')`
**Expected:** `false` (no crash)
**Analysis:**
- `storedHash.split(':')` returns `['', 'somehash']`
- `salt = ''`, `hash = 'somehash'`
- Condition `!salt || !hash` is `true` (empty string is falsy)
- Returns `false` ✓

**Result:** PASS - Handles gracefully

---

### Test 4: Hash with Colon but Empty Hash Part
**Input:** `verifyPassword('password', 'somesalt:')`
**Expected:** `false` (no crash)
**Analysis:**
- `storedHash.split(':')` returns `['somesalt', '']`
- `salt = 'somesalt'`, `hash = ''`
- Condition `!salt || !hash` is `true` (empty string is falsy)
- Returns `false` ✓

**Result:** PASS - Handles gracefully

---

### Test 5: Hash with Invalid Hex Characters
**Input:** `verifyPassword('password', 'salt123:notvalidhex!!!')`
**Expected:** `false` or error handling (no crash)
**Analysis:**
- `storedHash.split(':')` returns `['salt123', 'notvalidhex!!!']`
- `salt = 'salt123'`, `hash = 'notvalidhex!!!'`
- Condition `!salt || !hash` is `false`
- Proceeds to `pbkdf2Sync('password', 'salt123', ...)` - this will succeed
- Creates `Buffer.from('notvalidhex!!!', 'hex')` - Buffer.from with 'hex' encoding ignores invalid characters
- Buffer.from('notvalidhex!!!', 'hex') parses only valid hex characters ('e', 'a', 'd') and creates a buffer
- `timingSafeEqual` will compare buffers of potentially different lengths

**Potential Issue:** If the buffers have different lengths, `timingSafeEqual` will throw an error!

**Action Required:** Need to verify buffer lengths match or add length validation

**Result:** POTENTIAL ISSUE - May throw on length mismatch

---

### Test 6: Hash with Non-Hex Characters (G, H, etc.)
**Input:** `verifyPassword('password', 'abc123:GHIJKLMNOP')`
**Expected:** `false` (no crash)
**Analysis:**
- Similar to Test 5
- `Buffer.from('GHIJKLMNOP', 'hex')` will ignore non-hex characters
- May cause buffer length mismatch with `timingSafeEqual`

**Result:** POTENTIAL ISSUE - Same as Test 5

---

### Test 7: Hash with Short Hash Value
**Input:** `verifyPassword('password', 'salt:abc')`
**Expected:** `false` (no crash)
**Analysis:**
- pbkdf2Sync generates 64-byte (128 hex chars) hash
- `Buffer.from('abc', 'hex')` creates 2-byte buffer (only 'ab' and 'c' is ignored since hex needs pairs)
- Length mismatch: 2 bytes vs 64 bytes
- `timingSafeEqual` will throw: "Input buffers must have the same byte length"

**Result:** POTENTIAL ISSUE - Will throw error on length mismatch

---

## Critical Finding

The current implementation has a **vulnerability**: when `timingSafeEqual` receives buffers of different lengths, it throws an error instead of returning false. This can happen with:

1. Malformed hex strings (non-hex characters)
2. Short hash values
3. Any hash that doesn't match the expected 128-character hex format

## Recommended Fix

Add buffer length validation before calling `timingSafeEqual`:

```typescript
export function verifyPassword(password: string, storedHash: string): boolean {
  const [salt, hash] = storedHash.split(':');
  if (!salt || !hash) return false;

  const verifyHash = pbkdf2Sync(password, salt, ITERATIONS, KEY_LENGTH, DIGEST).toString('hex');
  const hashBuffer = Buffer.from(hash, 'hex');
  const verifyHashBuffer = Buffer.from(verifyHash, 'hex');

  // Ensure buffers have the same length before constant-time comparison
  if (hashBuffer.length !== verifyHashBuffer.length) {
    return false;
  }

  return timingSafeEqual(hashBuffer, verifyHashBuffer);
}
```

OR use try-catch:

```typescript
export function verifyPassword(password: string, storedHash: string): boolean {
  const [salt, hash] = storedHash.split(':');
  if (!salt || !hash) return false;

  try {
    const verifyHash = pbkdf2Sync(password, salt, ITERATIONS, KEY_LENGTH, DIGEST).toString('hex');
    return timingSafeEqual(Buffer.from(hash, 'hex'), Buffer.from(verifyHash, 'hex'));
  } catch (error) {
    // timingSafeEqual throws if buffer lengths don't match
    return false;
  }
}
```

## Verification Status

- ✅ Empty string handled gracefully
- ✅ Hash without colon separator handled gracefully
- ✅ Empty salt handled gracefully
- ✅ Empty hash part handled gracefully
- ⚠️  Invalid hex characters may cause crash (buffer length mismatch)
- ⚠️  Short hash values will cause crash (buffer length mismatch)
- ⚠️  Any malformed hash may cause crash

## Conclusion

The function handles basic edge cases well (empty strings, missing separators) but **FAILS** to handle edge cases where malformed hashes cause buffer length mismatches. The function will throw an error instead of returning false, which could cause authentication endpoint crashes.

**Recommendation:** Implement the suggested fix before marking this subtask as complete.
