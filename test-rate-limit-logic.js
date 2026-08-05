// Simple test to verify rate limiting configuration is correct
// Run with: node test-rate-limit-logic.js

const fs = require('fs');
const path = require('path');

console.log('='.repeat(60));
console.log('Rate Limiting Configuration Verification');
console.log('='.repeat(60));
console.log('');

// Read and parse the config file
const configPath = path.join(__dirname, 'src', 'lib', 'rate-limit', 'config.ts');
const configContent = fs.readFileSync(configPath, 'utf8');

// Extract configuration values
const extractConfig = (name) => {
  const regex = new RegExp(`const ${name}_CONFIG:[\\s\\S]*?maxRequests:\\s*(\\d+)[\\s\\S]*?windowSeconds:\\s*([^,]+)`);
  const match = configContent.match(regex);
  if (match) {
    let windowSec = match[2].trim();
    // Evaluate simple expressions like "15 * 60"
    windowSec = eval(windowSec.replace(/\/\/.*$/gm, ''));
    return {
      maxRequests: parseInt(match[1]),
      windowSeconds: windowSec
    };
  }
  return null;
};

const configs = {
  'AUTH (Login)': extractConfig('AUTH'),
  'REGISTER': extractConfig('REGISTER'),
  'VERIFICATION (Resend)': extractConfig('VERIFICATION'),
  'CHAT': extractConfig('CHAT'),
};

console.log('Configuration Summary:');
console.log('-'.repeat(60));

let allCorrect = true;

// Expected configurations
const expected = {
  'AUTH (Login)': { maxRequests: 5, windowSeconds: 15 * 60 },
  'REGISTER': { maxRequests: 3, windowSeconds: 60 * 60 },
  'VERIFICATION (Resend)': { maxRequests: 3, windowSeconds: 60 * 60 },
  'CHAT': { maxRequests: 20, windowSeconds: 60 },
};

for (const [name, config] of Object.entries(configs)) {
  if (config) {
    const windowMinutes = config.windowSeconds / 60;
    const exp = expected[name];
    const correct = config.maxRequests === exp.maxRequests &&
                   config.windowSeconds === exp.windowSeconds;

    const status = correct ? '✓' : '✗';
    allCorrect = allCorrect && correct;

    console.log(`${status} ${name}:`);
    console.log(`  Max Requests: ${config.maxRequests}`);
    console.log(`  Window: ${windowMinutes} minute(s) (${config.windowSeconds}s)`);
    if (!correct) {
      console.log(`  EXPECTED: ${exp.maxRequests} requests / ${exp.windowSeconds}s`);
    }
    console.log('');
  }
}

console.log('='.repeat(60));

// Check endpoint implementations
console.log('Endpoint Implementation Check:');
console.log('-'.repeat(60));

const checkEndpoint = (filePath, expectedType, endpointName) => {
  const content = fs.readFileSync(filePath, 'utf8');
  const match = content.match(/rateLimit\(request,\s*'([^']+)'\)/);

  if (match) {
    const actualType = match[1];
    const correct = actualType === expectedType;
    const status = correct ? '✓' : '✗';

    console.log(`${status} ${endpointName}: uses '${actualType}' type`);
    if (!correct) {
      console.log(`  EXPECTED: '${expectedType}'`);
      allCorrect = false;
    }
    return correct;
  } else {
    console.log(`✗ ${endpointName}: No rate limiting found!`);
    allCorrect = false;
    return false;
  }
};

checkEndpoint(
  path.join(__dirname, 'src', 'app', 'api', 'auth', 'login', 'route.ts'),
  'auth',
  'Login endpoint'
);

checkEndpoint(
  path.join(__dirname, 'src', 'app', 'api', 'auth', 'register', 'route.ts'),
  'register',
  'Register endpoint'
);

checkEndpoint(
  path.join(__dirname, 'src', 'app', 'api', 'auth', 'resend-verification', 'route.ts'),
  'verification',
  'Resend verification endpoint'
);

checkEndpoint(
  path.join(__dirname, 'src', 'app', 'api', 'chat', 'route.ts'),
  'chat',
  'Chat endpoint'
);

console.log('');
console.log('='.repeat(60));

if (allCorrect) {
  console.log('✓ All rate limiting configurations are CORRECT!');
  console.log('');
  console.log('Summary:');
  console.log('  • Login: 5 requests per 15 minutes (brute force protection)');
  console.log('  • Register: 3 requests per hour (spam prevention)');
  console.log('  • Resend verification: 3 requests per hour (email spam prevention)');
  console.log('  • Chat: 20 requests per minute (API abuse prevention)');
  console.log('');
  console.log('All endpoints are using the correct rate limit types!');
  process.exit(0);
} else {
  console.log('✗ Some configurations are INCORRECT - please review above');
  process.exit(1);
}
