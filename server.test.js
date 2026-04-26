const http = require('http');
const assert = require('assert');
const server = require('./server');

const PORT = 3456;

function request(path) {
  return new Promise((resolve, reject) => {
    const req = http.get(`http://127.0.0.1:${PORT}${path}`, (res) => {
      let data = '';
      res.on('data', chunk => data += chunk);
      res.on('end', () => {
        try {
          resolve({ statusCode: res.statusCode, body: JSON.parse(data) });
        } catch (e) {
          resolve({ statusCode: res.statusCode, body: data });
        }
      });
    });
    req.on('error', reject);
  });
}

async function runTests() {
  await new Promise((resolve, reject) => {
    server.listen(PORT, (err) => {
      if (err) reject(err);
      else resolve();
    });
  });

  try {
    // Test /version returns 200 and a commit SHA
    const versionRes = await request('/version');
    assert.strictEqual(versionRes.statusCode, 200, 'Expected status 200 for /version');
    assert.ok(versionRes.body.commit, 'Expected body to contain "commit"');
    assert.strictEqual(typeof versionRes.body.commit, 'string', 'Expected commit to be a string');
    assert.strictEqual(versionRes.body.commit.length, 40, 'Expected commit SHA to be 40 characters');

    // Test unknown route returns 404
    const notFoundRes = await request('/unknown');
    assert.strictEqual(notFoundRes.statusCode, 404, 'Expected status 404 for unknown route');

    console.log('All tests passed.');
  } finally {
    server.close();
  }
}

runTests().catch((err) => {
  console.error('Test failed:', err);
  process.exit(1);
});
