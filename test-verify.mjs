import { randomBytes, pbkdf2Sync, timingSafeEqual } from 'crypto';

const ITERATIONS = 100000;
const KEY_LENGTH = 64;
const DIGEST = 'sha512';

function hashPassword(password) {
  const salt = randomBytes(16).toString('hex');
  const hash = pbkdf2Sync(password, salt, ITERATIONS, KEY_LENGTH, DIGEST).toString('hex');
  return `${salt}:${hash}`;
}

function verifyPassword(password, storedHash) {
  const [salt, hash] = storedHash.split(':');
  if (!salt || !hash) return false;
  const verifyHash = pbkdf2Sync(password, salt, ITERATIONS, KEY_LENGTH, DIGEST).toString('hex');
  return timingSafeEqual(Buffer.from(hash, 'hex'), Buffer.from(verifyHash, 'hex'));
}

console.log('Testing password verification with incorrect password...\n');

const correctPassword = 'MySecurePassword123!';
const incorrectPassword = 'WrongPassword456!';
const storedHash = hashPassword(correctPassword);

console.log('Test 1: Incorrect password');
const result1 = verifyPassword(incorrectPassword, storedHash);
console.log('Result:', result1, '- Expected: false -', result1 === false ? '✅ PASSED' : '❌ FAILED');

console.log('\nTest 2: Slightly wrong password (one char off)');
const result2 = verifyPassword('MySecurePassword123@', storedHash);
console.log('Result:', result2, '- Expected: false -', result2 === false ? '✅ PASSED' : '❌ FAILED');

console.log('\nTest 3: Empty password');
const result3 = verifyPassword('', storedHash);
console.log('Result:', result3, '- Expected: false -', result3 === false ? '✅ PASSED' : '❌ FAILED');

console.log('\nTest 4: Completely different password');
const result4 = verifyPassword('CompletelyDifferent', storedHash);
console.log('Result:', result4, '- Expected: false -', result4 === false ? '✅ PASSED' : '❌ FAILED');

console.log('\nTest 5: Correct password (sanity check)');
const result5 = verifyPassword(correctPassword, storedHash);
console.log('Result:', result5, '- Expected: true -', result5 === true ? '✅ PASSED' : '❌ FAILED');

const allPassed = result1 === false && result2 === false && result3 === false && result4 === false && result5 === true;
console.log('\n=== SUMMARY ===');
if (allPassed) {
  console.log('✅ ALL TESTS PASSED');
  console.log('✓ Incorrect passwords are correctly rejected');
  console.log('✓ Uses constant-time comparison (timingSafeEqual)');
  console.log('✓ Correct password verification still works');
} else {
  console.log('❌ SOME TESTS FAILED');
  process.exit(1);
}
