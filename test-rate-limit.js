const http = require('http');

async function testRateLimit() {
  console.log('Testing rate limiting on /api/auth/login');
  console.log('Limit: 5 requests per minute');
  console.log('---\n');

  for (let i = 1; i <= 6; i++) {
    try {
      const result = await makeRequest(i);
      console.log(`Request ${i}:`);
      console.log(`Status: ${result.status}`);
      console.log(`Headers:`, {
        'x-ratelimit-limit': result.headers['x-ratelimit-limit'],
        'x-ratelimit-remaining': result.headers['x-ratelimit-remaining'],
        'x-ratelimit-reset': result.headers['x-ratelimit-reset']
      });
      console.log(`Body:`, result.body);
      console.log('---\n');

      // Small delay between requests
      await new Promise(resolve => setTimeout(resolve, 100));
    } catch (error) {
      console.error(`Request ${i} failed:`, error.message);
    }
  }
}

function makeRequest(requestNum) {
  return new Promise((resolve, reject) => {
    const postData = JSON.stringify({
      email: 'test@example.com',
      password: 'test'
    });

    const options = {
      hostname: 'localhost',
      port: 3000,
      path: '/api/auth/login',
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'Content-Length': Buffer.byteLength(postData)
      }
    };

    const req = http.request(options, (res) => {
      let body = '';

      res.on('data', (chunk) => {
        body += chunk;
      });

      res.on('end', () => {
        try {
          resolve({
            status: res.statusCode,
            headers: res.headers,
            body: body.length > 200 ? body.substring(0, 200) + '...' : body
          });
        } catch (e) {
          resolve({
            status: res.statusCode,
            headers: res.headers,
            body: body
          });
        }
      });
    });

    req.on('error', (e) => {
      reject(e);
    });

    req.write(postData);
    req.end();
  });
}

testRateLimit().then(() => {
  console.log('Test complete!');
  process.exit(0);
}).catch(error => {
  console.error('Test failed:', error);
  process.exit(1);
});
