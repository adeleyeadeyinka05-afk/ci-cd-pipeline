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
