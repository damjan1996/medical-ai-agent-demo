const BASE_URL = process.env.TEST_URL || 'http://localhost:3000';

interface TestResult {
  name: string;
  passed: boolean;
  error?: string;
}

const results: TestResult[] = [];

async function test(name: string, fn: () => Promise<void>) {
  try {
    await fn();
    results.push({ name, passed: true });
    console.log(`✅ ${name}`);
  } catch (error) {
    results.push({ name, passed: false, error: String(error) });
    console.log(`❌ ${name}: ${error.message}`);
  }
}

function assert(condition: boolean, message: string) {
  if (!condition) throw new Error(message);
}

async function fetchPage(path: string = '/en') {
  const response = await fetch(`${BASE_URL}${path}`, {
    redirect: 'follow',
  });
  return response;
}

async function main() {
  console.log('\n🔒 Security Headers Verification\n');
  console.log('='.repeat(50));
  console.log(`Testing: ${BASE_URL}\n`);

  let response: Response;

  try {
    response = await fetchPage('/en');
    console.log(`Status: ${response.status} ${response.statusText}`);
    console.log(`URL: ${response.url}\n`);
  } catch (error) {
    console.log(`\n❌ FATAL: Cannot connect to ${BASE_URL}`);
    console.log(`   Make sure the development server is running with: npm run dev\n`);
    process.exit(1);
  }

  // ============================================
  // SECURITY HEADERS VERIFICATION
  // ============================================
  console.log('🔐 SECURITY HEADERS\n');

  await test('X-Frame-Options header is set to DENY', async () => {
    const header = response.headers.get('x-frame-options');
    assert(header !== null, 'X-Frame-Options header is missing');
    assert(header === 'DENY', `Expected 'DENY', got '${header}'`);
  });

  await test('X-Content-Type-Options header is set to nosniff', async () => {
    const header = response.headers.get('x-content-type-options');
    assert(header !== null, 'X-Content-Type-Options header is missing');
    assert(header === 'nosniff', `Expected 'nosniff', got '${header}'`);
  });

  await test('Referrer-Policy header is configured', async () => {
    const header = response.headers.get('referrer-policy');
    assert(header !== null, 'Referrer-Policy header is missing');
    assert(
      header === 'strict-origin-when-cross-origin',
      `Expected 'strict-origin-when-cross-origin', got '${header}'`
    );
  });

  await test('Strict-Transport-Security header is configured', async () => {
    const header = response.headers.get('strict-transport-security');
    if (process.env.NODE_ENV === 'production') {
      assert(header !== null, 'Strict-Transport-Security header is missing in production');
      assert(
        header.includes('max-age=31536000'),
        `Expected max-age=31536000 or higher, got '${header}'`
      );
      assert(
        header.includes('includeSubDomains'),
        `Expected includeSubDomains directive, got '${header}'`
      );
    } else {
      console.log('   ℹ️  HSTS not required in development mode');
    }
  });

  await test('Permissions-Policy header restricts features', async () => {
    const header = response.headers.get('permissions-policy');
    assert(header !== null, 'Permissions-Policy header is missing');
    assert(
      header.includes('camera=()'),
      `Expected camera=() restriction, got '${header}'`
    );
    assert(
      header.includes('microphone=()'),
      `Expected microphone=() restriction, got '${header}'`
    );
    assert(
      header.includes('geolocation=()'),
      `Expected geolocation=() restriction, got '${header}'`
    );
  });

  await test('Content-Security-Policy header is configured', async () => {
    const header = response.headers.get('content-security-policy');
    assert(header !== null, 'Content-Security-Policy header is missing');

    const requiredDirectives = [
      "default-src 'self'",
      "frame-ancestors 'none'",
      "base-uri 'self'",
      "form-action 'self'",
    ];

    for (const directive of requiredDirectives) {
      assert(
        header.includes(directive),
        `CSP missing required directive: ${directive}`
      );
    }
  });

  await test('CSP allows necessary script sources for Next.js', async () => {
    const header = response.headers.get('content-security-policy');
    assert(header !== null, 'Content-Security-Policy header is missing');
    assert(
      header.includes("script-src 'self'"),
      `CSP must allow 'self' for scripts`
    );
  });

  await test('CSP allows necessary style sources', async () => {
    const header = response.headers.get('content-security-policy');
    assert(header !== null, 'Content-Security-Policy header is missing');
    assert(
      header.includes("style-src 'self'"),
      `CSP must allow 'self' for styles`
    );
  });

  // ============================================
  // SUMMARY
  // ============================================
  console.log('\n' + '='.repeat(50));
  console.log('📊 SUMMARY\n');

  const passed = results.filter((r) => r.passed).length;
  const failed = results.filter((r) => !r.passed).length;
  const total = results.length;

  console.log(`Total tests: ${total}`);
  console.log(`✅ Passed: ${passed}`);
  console.log(`❌ Failed: ${failed}`);

  if (failed > 0) {
    console.log('\n⚠️  Some security headers are missing or misconfigured!');
    console.log('\n💡 Troubleshooting steps:');
    console.log('   1. Restart the development server: npm run dev');
    console.log('   2. next.config.mjs changes require a server restart');
    console.log('   3. Verify middleware.ts is being executed for your route');
    console.log('   4. Check that the route matches the middleware matcher pattern\n');
    process.exit(1);
  } else {
    console.log('\n✨ All security headers are properly configured!\n');
    process.exit(0);
  }
}

main().catch((error) => {
  console.error('\n💥 Fatal error:', error);
  process.exit(1);
});
