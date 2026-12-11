const test = require('node:test');
const assert = require('node:assert');
const { greet, health } = require('../src/app');

test('greet uses the name', () => {
  assert.strictEqual(greet('Ada'), 'Hello, Ada!');
});

test('greet trims spaces', () => {
  assert.strictEqual(greet('  Ada  '), 'Hello, Ada!');
});

test('greet falls back for empty or missing names', () => {
  assert.strictEqual(greet(''), 'Hello, stranger!');
  assert.strictEqual(greet(), 'Hello, stranger!');
});

test('health reports ok and the version', () => {
  assert.deepStrictEqual(health(), { status: 'ok', version: '1.0.0' });
});
