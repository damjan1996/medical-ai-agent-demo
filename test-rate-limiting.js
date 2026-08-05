/**
 * End-to-End Rate Limiting Verification Script
 *
 * Tests rate limiting functionality across all protected endpoints:
 * - /api/auth/login (5 req/min)
 * - /api/auth/register (5 req/min)
 * - /api/chat (10 req/min)
 */

const BASE_URL = 'http://localhost:3000';

// ANSI color codes for better output readability
const colors = {
  reset: '\x1b[0m',
  green: '\x1b[32m',
  red: '\x1b[31m',
  yellow: '\x1b[33m',
  blue: '\x1b[34m',
  cyan: '\x1b[36m',
};

function log(message, color = colors.reset) {
  console.log(`${color}${message}${colors.reset}`);
}

function logSuccess(message) {
  log(`✓ ${message}`, colors.green);
}

function logError(message) {
  log(`✗ ${message}`, colors.red);
}

function logInfo(message) {
  log(`ℹ ${message}`, colors.blue);
}

function logWarning(message) {
  log(`⚠ ${message}`, colors.yellow);
}

/**
 * Send multiple requests to an endpoint and track responses
 */
async function testEndpoint(endpoint, method, body, maxRequests, expectedLimit, testName) {
  log(`\n${'='.repeat(60)}`, colors.cyan);
  log(`Testing: ${testName}`, colors.cyan);
  log(`Endpoint: ${method} ${endpoint}`, colors.cyan);
  log(`Expected limit: ${expectedLimit} requests/minute`, colors.cyan);
  log(`Sending: ${maxRequests} requests`, colors.cyan);
  log('='.repeat(60), colors.cyan);

  const results = {
    success: 0,
    rateLimited: 0,
    errors: 0,
    responses: [],
  };

  for (let i = 1; i <= maxRequests; i++) {
    try {
      const response = await fetch(`${BASE_URL}${endpoint}`, {
        method,
        headers: {
          'Content-Type': 'application/json',
        },
        body: body ? JSON.stringify(body) : undefined,
      });

      const statusCode = response.status;
      const data = await response.json().catch(() => ({}));

      // Extract rate limit headers
      const headers = {
        limit: response.headers.get('X-RateLimit-Limit'),
        remaining: response.headers.get('X-RateLimit-Remaining'),
        reset: response.headers.get('X-RateLimit-Reset'),
        retryAfter: response.headers.get('Retry-After'),
      };

      results.responses.push({
        requestNumber: i,
        statusCode,
        data,
        headers,
      });

      if (statusCode === 429) {
        results.rateLimited++;
        logWarning(`Request ${i}: Rate limited (429) - ${data.error || 'Too many requests'}`);
        if (headers.retryAfter) {
          logInfo(`  Retry after: ${headers.retryAfter} seconds`);
        }
      } else if (statusCode >= 200 && statusCode < 300) {
        results.success++;
        logSuccess(`Request ${i}: Success (${statusCode}) - Remaining: ${headers.remaining || 'N/A'}`);
      } else if (statusCode >= 400) {
        results.errors++;
        log(`Request ${i}: Error (${statusCode}) - ${data.error || 'Unknown error'}`, colors.yellow);
      } else {
        logInfo(`Request ${i}: Status ${statusCode}`);
      }

      // Small delay between requests to ensure they're processed in order
      await new Promise(resolve => setTimeout(resolve, 100));
    } catch (error) {
      results.errors++;
      logError(`Request ${i}: Network error - ${error.message}`);
    }
  }

  // Validate results
  log('\n--- Test Results ---', colors.cyan);
  log(`Successful requests: ${results.success}`);
  log(`Rate limited (429): ${results.rateLimited}`);
  log(`Errors: ${results.errors}`);

  // Determine if test passed
  const expectedRateLimited = maxRequests - expectedLimit;
  const expectedSuccess = expectedLimit;

  let passed = true;

  if (results.success < expectedSuccess) {
    logError(`Expected at least ${expectedSuccess} successful requests, got ${results.success}`);
    passed = false;
  }

  if (results.rateLimited < expectedRateLimited) {
    logError(`Expected at least ${expectedRateLimited} rate limited requests, got ${results.rateLimited}`);
    passed = false;
  }

  // Check that rate limiting kicked in at the right request number
  const firstRateLimitedRequest = results.responses.find(r => r.statusCode === 429);
  if (firstRateLimitedRequest) {
    const expectedFirstRateLimit = expectedLimit + 1;
    if (firstRateLimitedRequest.requestNumber === expectedFirstRateLimit) {
      logSuccess(`Rate limiting correctly triggered at request ${firstRateLimitedRequest.requestNumber}`);
    } else {
      logError(`Rate limiting triggered at request ${firstRateLimitedRequest.requestNumber}, expected ${expectedFirstRateLimit}`);
      passed = false;
    }
  }

  if (passed) {
    logSuccess(`\n✓ ${testName} PASSED`);
  } else {
    logError(`\n✗ ${testName} FAILED`);
  }

  return { passed, results };
}

/**
 * Wait for rate limit to reset
 */
async function waitForReset(seconds) {
  log(`\nWaiting ${seconds} seconds for rate limit to reset...`, colors.yellow);
  for (let i = seconds; i > 0; i--) {
    process.stdout.write(`\r${colors.yellow}Time remaining: ${i} seconds${colors.reset}`);
    await new Promise(resolve => setTimeout(resolve, 1000));
  }
  process.stdout.write('\r' + ' '.repeat(50) + '\r');
  logSuccess('Rate limit reset period complete');
}

/**
 * Test that normal requests work after rate limit reset
 */
async function testNormalRequest(endpoint, method, body, testName) {
  log(`\nTesting: ${testName}`, colors.cyan);

  try {
    const response = await fetch(`${BASE_URL}${endpoint}`, {
      method,
      headers: {
        'Content-Type': 'application/json',
      },
      body: body ? JSON.stringify(body) : undefined,
    });

    const statusCode = response.status;
    const remaining = response.headers.get('X-RateLimit-Remaining');

    if (statusCode === 429) {
      logError(`Request was rate limited (should have reset)`);
      return false;
    } else if (statusCode >= 200) {
      logSuccess(`Normal request successful (${statusCode}) - Remaining: ${remaining || 'N/A'}`);
      return true;
    } else {
      logWarning(`Request returned ${statusCode} (not rate limited, but not successful)`);
      return true; // Still counts as "not rate limited"
    }
  } catch (error) {
    logError(`Network error: ${error.message}`);
    return false;
  }
}

/**
 * Main test runner
 */
async function runTests() {
  log('\n╔════════════════════════════════════════════════════════════╗', colors.cyan);
  log('║     Rate Limiting End-to-End Verification                 ║', colors.cyan);
  log('╚════════════════════════════════════════════════════════════╝', colors.cyan);

  logInfo('\nChecking if dev server is running...');

  try {
    const response = await fetch(BASE_URL);
    if (!response.ok) {
      logWarning('Server responded but may not be fully ready');
    } else {
      logSuccess('Dev server is running');
    }
  } catch (error) {
    logError('Dev server is not running!');
    logError('Please start the dev server with: npm run dev');
    process.exit(1);
  }

  const testResults = [];

  // Test 1: Login endpoint (5 req/min, send 6)
  const loginResult = await testEndpoint(
    '/api/auth/login',
    'POST',
    { email: 'test@example.com', password: 'password123' },
    6,
    5,
    'Login Endpoint Rate Limiting'
  );
  testResults.push(loginResult);

  // Wait a bit before testing register (different endpoint, but good practice)
  await new Promise(resolve => setTimeout(resolve, 2000));

  // Test 2: Register endpoint (5 req/min, send 6)
  const registerResult = await testEndpoint(
    '/api/auth/register',
    'POST',
    { email: 'newuser@example.com', password: 'password123', name: 'Test User' },
    6,
    5,
    'Register Endpoint Rate Limiting'
  );
  testResults.push(registerResult);

  // Wait a bit before testing chat
  await new Promise(resolve => setTimeout(resolve, 2000));

  // Test 3: Chat endpoint (10 req/min, send 11)
  const chatResult = await testEndpoint(
    '/api/chat',
    'POST',
    { messages: [{ role: 'user', content: 'Hello' }] },
    11,
    10,
    'Chat Endpoint Rate Limiting'
  );
  testResults.push(chatResult);

  // Wait for rate limit to reset
  await waitForReset(65);

  // Test 4: Verify normal requests work after reset
  log('\n' + '='.repeat(60), colors.cyan);
  log('Testing Normal Requests After Reset', colors.cyan);
  log('='.repeat(60), colors.cyan);

  const normalTests = [
    await testNormalRequest(
      '/api/auth/login',
      'POST',
      { email: 'test@example.com', password: 'password123' },
      'Login endpoint after reset'
    ),
    await testNormalRequest(
      '/api/auth/register',
      'POST',
      { email: 'another@example.com', password: 'password123', name: 'Another User' },
      'Register endpoint after reset'
    ),
    await testNormalRequest(
      '/api/chat',
      'POST',
      { messages: [{ role: 'user', content: 'Test message' }] },
      'Chat endpoint after reset'
    ),
  ];

  // Final summary
  log('\n╔════════════════════════════════════════════════════════════╗', colors.cyan);
  log('║                    FINAL TEST SUMMARY                      ║', colors.cyan);
  log('╚════════════════════════════════════════════════════════════╝', colors.cyan);

  const allPassed = testResults.every(r => r.passed) && normalTests.every(t => t);

  testResults.forEach((result, index) => {
    const testNames = ['Login Rate Limiting', 'Register Rate Limiting', 'Chat Rate Limiting'];
    const status = result.passed ? '✓ PASSED' : '✗ FAILED';
    const color = result.passed ? colors.green : colors.red;
    log(`${status} - ${testNames[index]}`, color);
  });

  const normalStatus = normalTests.every(t => t) ? '✓ PASSED' : '✗ FAILED';
  const normalColor = normalTests.every(t => t) ? colors.green : colors.red;
  log(`${normalStatus} - Normal Requests After Reset`, normalColor);

  log('');
  if (allPassed) {
    log('╔════════════════════════════════════════════════════════════╗', colors.green);
    log('║          ALL TESTS PASSED - RATE LIMITING WORKS! ✓        ║', colors.green);
    log('╚════════════════════════════════════════════════════════════╝', colors.green);
  } else {
    log('╔════════════════════════════════════════════════════════════╗', colors.red);
    log('║              SOME TESTS FAILED - SEE ABOVE ✗               ║', colors.red);
    log('╚════════════════════════════════════════════════════════════╝', colors.red);
  }

  log('\nVerification checklist:', colors.cyan);
  log('  • Login endpoint limited to 5 requests per minute');
  log('  • Register endpoint limited to 5 requests per minute');
  log('  • Chat endpoint limited to 10 requests per minute');
  log('  • Rate limit returns 429 with appropriate error message');
  log('  • Rate limit headers are present in responses');
  log('  • Normal requests work after rate limit reset');

  process.exit(allPassed ? 0 : 1);
}

// Run tests
runTests().catch(error => {
  logError(`\nUnexpected error: ${error.message}`);
  console.error(error);
  process.exit(1);
});
