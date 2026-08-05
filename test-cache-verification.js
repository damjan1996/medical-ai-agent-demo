/**
 * Test script to verify audio cache hit/miss behavior and performance
 * Run with: node test-cache-verification.js
 */

const http = require('http');

const API_URL = 'http://localhost:3000/api/voice/synthesize';

// Test payloads
const testCases = [
  { text: 'Hello, welcome to the pharmacy', language: 'en', name: 'English greeting' },
  { text: 'Guten Tag, willkommen in der Apotheke', language: 'de', name: 'German greeting' },
  { text: 'שלום, ברוכים הבאים לבית המרקחת', language: 'he', name: 'Hebrew greeting' },
];

function makeRequest(payload) {
  return new Promise((resolve, reject) => {
    const startTime = Date.now();
    const data = JSON.stringify(payload);

    const options = {
      hostname: 'localhost',
      port: 3000,
      path: '/api/voice/synthesize',
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'Content-Length': data.length,
      },
    };

    const req = http.request(options, (res) => {
      const chunks = [];

      res.on('data', (chunk) => {
        chunks.push(chunk);
      });

      res.on('end', () => {
        const endTime = Date.now();
        const duration = endTime - startTime;
        const cacheStatus = res.headers['x-cache-status'];
        const contentType = res.headers['content-type'];
        const contentLength = parseInt(res.headers['content-length'] || '0');

        resolve({
          statusCode: res.statusCode,
          duration,
          cacheStatus,
          contentType,
          contentLength,
          audioSize: Buffer.concat(chunks).length,
        });
      });
    });

    req.on('error', (error) => {
      reject(error);
    });

    req.write(data);
    req.end();
  });
}

async function runTests() {
  console.log('='.repeat(70));
  console.log('Audio Cache Verification Test');
  console.log('='.repeat(70));
  console.log();

  // Check if server is running
  try {
    await new Promise((resolve, reject) => {
      const req = http.get('http://localhost:3000', (res) => {
        resolve();
      });
      req.on('error', reject);
      req.setTimeout(2000, () => {
        req.destroy();
        reject(new Error('Timeout'));
      });
    });
  } catch (error) {
    console.error('❌ Server is not running at http://localhost:3000');
    console.error('   Please start the dev server with: npm run dev');
    process.exit(1);
  }

  console.log('✅ Server is running\n');

  for (const testCase of testCases) {
    console.log(`Testing: ${testCase.name}`);
    console.log('-'.repeat(70));

    // First request (should be MISS)
    console.log('Request 1 (Cache MISS expected)...');
    const result1 = await makeRequest({ text: testCase.text, language: testCase.language });

    console.log(`  Status: ${result1.statusCode}`);
    console.log(`  Cache Status: ${result1.cacheStatus}`);
    console.log(`  Duration: ${result1.duration}ms`);
    console.log(`  Content Type: ${result1.contentType}`);
    console.log(`  Audio Size: ${result1.audioSize} bytes`);

    // Wait a moment
    await new Promise(resolve => setTimeout(resolve, 100));

    // Second request (should be HIT)
    console.log('\nRequest 2 (Cache HIT expected)...');
    const result2 = await makeRequest({ text: testCase.text, language: testCase.language });

    console.log(`  Status: ${result2.statusCode}`);
    console.log(`  Cache Status: ${result2.cacheStatus}`);
    console.log(`  Duration: ${result2.duration}ms`);
    console.log(`  Content Type: ${result2.contentType}`);
    console.log(`  Audio Size: ${result2.audioSize} bytes`);

    // Verify results
    console.log('\nVerification:');

    const checks = [
      {
        name: 'Both requests succeeded',
        pass: result1.statusCode === 200 && result2.statusCode === 200,
      },
      {
        name: 'First request was cache MISS',
        pass: result1.cacheStatus === 'MISS',
      },
      {
        name: 'Second request was cache HIT',
        pass: result2.cacheStatus === 'HIT',
      },
      {
        name: 'Both returned audio/mpeg',
        pass: result1.contentType === 'audio/mpeg' && result2.contentType === 'audio/mpeg',
      },
      {
        name: 'Audio sizes match',
        pass: result1.audioSize === result2.audioSize && result1.audioSize > 0,
      },
      {
        name: 'Cache HIT is faster (< 100ms)',
        pass: result2.duration < 100,
      },
      {
        name: 'Cache MISS took reasonable time (< 5000ms)',
        pass: result1.duration < 5000,
      },
      {
        name: 'Performance improvement (at least 5x faster)',
        pass: result1.duration / result2.duration >= 5,
      },
    ];

    let allPassed = true;
    checks.forEach(check => {
      const icon = check.pass ? '✅' : '❌';
      console.log(`  ${icon} ${check.name}`);
      if (!check.pass) allPassed = false;
    });

    console.log();
    console.log(`Performance Improvement: ${(result1.duration / result2.duration).toFixed(1)}x faster`);
    console.log('='.repeat(70));
    console.log();

    if (!allPassed) {
      console.error('❌ Some checks failed!');
      process.exit(1);
    }
  }

  console.log('✅ All tests passed!');
  console.log();
  console.log('Summary:');
  console.log('- Cache MISS and HIT behavior verified');
  console.log('- Performance improvement confirmed (cache hits are much faster)');
  console.log('- Audio quality preserved (same file size)');
  console.log('- Multi-language support verified (en, de, he)');
}

runTests().catch((error) => {
  console.error('Test failed with error:', error);
  process.exit(1);
});
