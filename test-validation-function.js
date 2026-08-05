/**
 * Direct validation function testing
 * This tests the validatePasswordStrength function without requiring the server
 */

// Mock the password validation logic for testing
const validatePasswordStrength = (password) => {
  const errors = [];

  if (password.length < 8) {
    errors.push('Password must be at least 8 characters long');
  }

  if (!/[A-Z]/.test(password)) {
    errors.push('Password must contain at least one uppercase letter');
  }

  if (!/[a-z]/.test(password)) {
    errors.push('Password must contain at least one lowercase letter');
  }

  if (!/[0-9]/.test(password)) {
    errors.push('Password must contain at least one number');
  }

  if (!/[!@#$%^&*()_+\-=\[\]{};':"\\|,.<>\/?]/.test(password)) {
    errors.push('Password must contain at least one special character');
  }

  return {
    valid: errors.length === 0,
    errors
  };
};

console.log('==========================================');
console.log('Password Validation Function Tests');
console.log('==========================================\n');

const testCases = [
  { name: 'Test 1: Weak password (test)', password: 'test', shouldPass: false },
  { name: 'Test 2: Short password (Ab1!)', password: 'Ab1!', shouldPass: false },
  { name: 'Test 3: No uppercase (abcd1234!)', password: 'abcd1234!', shouldPass: false },
  { name: 'Test 4: No lowercase (ABCD1234!)', password: 'ABCD1234!', shouldPass: false },
  { name: 'Test 5: No number (Abcdefgh!)', password: 'Abcdefgh!', shouldPass: false },
  { name: 'Test 6: No special char (Abcd1234)', password: 'Abcd1234', shouldPass: false },
  { name: 'Test 7: Strong password (Test1234!)', password: 'Test1234!', shouldPass: true },
  { name: 'Test 8: Strong password (MyP@ssw0rd)', password: 'MyP@ssw0rd', shouldPass: true },
];

let passed = 0;
let failed = 0;

testCases.forEach((testCase) => {
  console.log(testCase.name);
  console.log(`Password: '${testCase.password}'`);

  const result = validatePasswordStrength(testCase.password);

  console.log(`Valid: ${result.valid}`);
  if (result.errors.length > 0) {
    console.log(`Errors: ${result.errors.join('. ')}`);
  }

  const testPassed = result.valid === testCase.shouldPass;
  if (testPassed) {
    console.log('✓ PASS');
    passed++;
  } else {
    console.log(`✗ FAIL - Expected valid=${testCase.shouldPass} but got valid=${result.valid}`);
    failed++;
  }

  console.log('------------------------------------------\n');
});

console.log('==========================================');
console.log('Summary');
console.log('==========================================');
console.log(`Total Tests: ${testCases.length}`);
console.log(`Passed: ${passed}`);
console.log(`Failed: ${failed}`);
console.log('==========================================');

process.exit(failed > 0 ? 1 : 0);
