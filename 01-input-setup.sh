#!/usr/bin/env bash
mkdir -p src test scripts .github/workflows

cat > package.json <<'EOF_FILE'
{
  "name": "actions-pipeline-lab",
  "version": "1.0.0",
  "private": true,
  "description": "Small demo app for a CI/CD pipeline lab",
  "scripts": {
    "test": "node --test",
    "build": "node scripts/build.js"
  },
  "engines": {
    "node": ">=20"
  }
}
EOF_FILE

cat > package-lock.json <<'EOF_FILE'
{
  "name": "actions-pipeline-lab",
  "version": "1.0.0",
  "lockfileVersion": 3,
  "requires": true,
  "packages": {
    "": {
      "name": "actions-pipeline-lab",
      "version": "1.0.0",
      "engines": {
        "node": ">=20"
      }
    }
  }
}
EOF_FILE

cat > .gitignore <<'EOF_FILE'
node_modules/
dist/
EOF_FILE

cat > README.md <<'EOF_FILE'
# actions-pipeline-lab

Small Node.js demo app used for a CI/CD and DevSecOps lab.

- `npm test` runs the tests
- `npm run build` writes the build output
EOF_FILE

cat > src/app.js <<'EOF_FILE'
const { version } = require('../package.json');

function greet(name) {
  if (typeof name !== 'string' || name.trim() === '') {
    return 'Hello, stranger!';
  }
  return `Hello, ${name.trim()}!`;
}

function health() {
  return { status: 'ok', version };
}

module.exports = { greet, health };
EOF_FILE

cat > test/app.test.js <<'EOF_FILE'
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
EOF_FILE

cat > scripts/build.js <<'EOF_FILE'
const fs = require('node:fs');
const path = require('node:path');
const { name, version } = require('../package.json');

const out = path.join(__dirname, '..', 'dist');
fs.rmSync(out, { recursive: true, force: true });
fs.mkdirSync(out, { recursive: true });
fs.cpSync(path.join(__dirname, '..', 'src'), path.join(out, 'src'), { recursive: true });
fs.writeFileSync(
  path.join(out, 'build-info.json'),
  JSON.stringify({ name, version, builtAt: new Date().toISOString() }, null, 2) + '\n'
);
console.log(`Built ${name} v${version}`);
EOF_FILE

cat > .github/workflows/ci.yml <<'EOF_FILE'
name: Basic CI

on:
  push:
    branches: [main]
  pull_request:

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with:
          node-version: 20
          cache: npm
      - run: npm ci
      - run: npm test
      - run: npm run build
EOF_FILE

echo "Input files written: app, tests, build script, basic CI."
