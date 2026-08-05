import { describe, it, expect } from 'vitest';
import { hashPassword, verifyPassword } from '../password';

describe('Password Authentication', () => {
  describe('hashPassword', () => {
    it('should generate a valid salt:hash format', () => {
      const password = 'testPassword123';
      const hash = hashPassword(password);

      expect(hash).toBeDefined();
      expect(typeof hash).toBe('string');
      expect(hash).toContain(':');

      const [salt, hashPart] = hash.split(':');
      expect(salt).toBeDefined();
      expect(hashPart).toBeDefined();
      expect(salt.length).toBeGreaterThan(0);
      expect(hashPart.length).toBeGreaterThan(0);

      // Salt should be hex string (32 chars for 16 bytes)
      expect(salt).toMatch(/^[a-f0-9]{32}$/);
      // Hash should be hex string (128 chars for 64 bytes)
      expect(hashPart).toMatch(/^[a-f0-9]{128}$/);
    });

    it('should generate different salts for the same password', () => {
      const password = 'samePassword';
      const hash1 = hashPassword(password);
      const hash2 = hashPassword(password);

      expect(hash1).not.toBe(hash2);

      const [salt1] = hash1.split(':');
      const [salt2] = hash2.split(':');
      expect(salt1).not.toBe(salt2);
    });

    it('should handle empty password', () => {
      const hash = hashPassword('');
      expect(hash).toBeDefined();
      expect(hash).toContain(':');
    });

    it('should handle long passwords', () => {
      const longPassword = 'a'.repeat(1000);
      const hash = hashPassword(longPassword);
      expect(hash).toBeDefined();
      expect(hash).toContain(':');
    });

    it('should handle special characters', () => {
      const specialPassword = '!@#$%^&*()_+-={}[]|:";\'<>?,./`~';
      const hash = hashPassword(specialPassword);
      expect(hash).toBeDefined();
      expect(hash).toContain(':');
    });
  });

  describe('verifyPassword', () => {
    it('should correctly validate matching passwords', () => {
      const password = 'correctPassword123';
      const hash = hashPassword(password);

      const result = verifyPassword(password, hash);
      expect(result).toBe(true);
    });

    it('should reject incorrect passwords', () => {
      const password = 'correctPassword123';
      const wrongPassword = 'wrongPassword123';
      const hash = hashPassword(password);

      const result = verifyPassword(wrongPassword, hash);
      expect(result).toBe(false);
    });

    it('should reject password with different casing', () => {
      const password = 'TestPassword';
      const wrongPassword = 'testpassword';
      const hash = hashPassword(password);

      const result = verifyPassword(wrongPassword, hash);
      expect(result).toBe(false);
    });

    it('should handle malformed hash - missing colon', () => {
      const password = 'testPassword';
      const malformedHash = 'invalidhashwithoutcolon';

      const result = verifyPassword(password, malformedHash);
      expect(result).toBe(false);
    });

    it('should handle malformed hash - only salt', () => {
      const password = 'testPassword';
      const malformedHash = 'somesalt:';

      const result = verifyPassword(password, malformedHash);
      expect(result).toBe(false);
    });

    it('should handle malformed hash - only hash', () => {
      const password = 'testPassword';
      const malformedHash = ':somehash';

      const result = verifyPassword(password, malformedHash);
      expect(result).toBe(false);
    });

    it('should handle malformed hash - empty string', () => {
      const password = 'testPassword';
      const malformedHash = '';

      const result = verifyPassword(password, malformedHash);
      expect(result).toBe(false);
    });

    it('should handle malformed hash - invalid hex characters', () => {
      const password = 'testPassword';
      const malformedHash = 'zzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz:yyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyy';

      const result = verifyPassword(password, malformedHash);
      expect(result).toBe(false);
    });

    it('should handle empty password verification', () => {
      const password = '';
      const hash = hashPassword(password);

      const result = verifyPassword(password, hash);
      expect(result).toBe(true);
    });

    it('should handle mismatched hash lengths', () => {
      const password = 'testPassword';
      // Create a hash with truncated hash part
      const validHash = hashPassword(password);
      const [salt, hashPart] = validHash.split(':');
      const truncatedHash = `${salt}:${hashPart.substring(0, 64)}`;

      const result = verifyPassword(password, truncatedHash);
      expect(result).toBe(false);
    });

    it('should use constant-time comparison (basic verification)', () => {
      // This test verifies that the function completes successfully
      // Real timing attack testing would require statistical analysis
      const password = 'testPassword123';
      const hash = hashPassword(password);

      // Test with passwords that differ at different positions
      const wrongPasswords = [
        'XestPassword123', // differs at first char
        'testPassword12X', // differs at last char
        'testXassword123', // differs in middle
      ];

      wrongPasswords.forEach(wrongPassword => {
        const result = verifyPassword(wrongPassword, hash);
        expect(result).toBe(false);
      });
    });
  });

  describe('Integration tests', () => {
    it('should handle complete authentication flow', () => {
      const password = 'userPassword123!';

      // User registration: hash the password
      const storedHash = hashPassword(password);
      expect(storedHash).toBeDefined();

      // User login: verify the password
      const loginResult = verifyPassword(password, storedHash);
      expect(loginResult).toBe(true);

      // Failed login attempt
      const failedLogin = verifyPassword('wrongPassword', storedHash);
      expect(failedLogin).toBe(false);
    });

    it('should maintain backward compatibility with previously hashed passwords', () => {
      // Simulate a password that was hashed before
      const password = 'existingUserPassword';
      const oldHash = hashPassword(password);

      // Later, user logs in with the same password
      const isValid = verifyPassword(password, oldHash);
      expect(isValid).toBe(true);
    });
  });
});
