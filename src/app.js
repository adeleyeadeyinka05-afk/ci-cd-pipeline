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
