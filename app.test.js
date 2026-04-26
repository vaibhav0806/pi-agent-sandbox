const { describe, it } = require('node:test');
const assert = require('node:assert');
const request = require('supertest');
const app = require('./app');

describe('GET /healthz', () => {
  it('should return 200 OK with body "ok"', async () => {
    const res = await request(app).get('/healthz');
    assert.strictEqual(res.status, 200);
    assert.strictEqual(res.text, 'ok');
  });
});
