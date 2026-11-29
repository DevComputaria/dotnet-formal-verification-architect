const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const { execFileSync, spawnSync } = require('node:child_process');

const root = path.join(__dirname, '..');
const name = 'dotnet-formal-verification-architect';
const skill = '.github/skills/' + name;
const mirror = '.claude/skills/' + name;
const instructions = '.github/instructions/formal-verification.instructions.md';

function files(dir, prefix = '') {
  return fs.readdirSync(path.join(dir, prefix), { withFileTypes: true }).flatMap(entry => {
    const key = prefix + entry.name;
    return entry.isDirectory() ? files(dir, key + '/') : [key];
  }).sort();
}

function checkCopy(dir) {
  const source = path.join(root, skill);
  assert.deepEqual(files(dir), files(source));
  for (const file of files(source)) {
    assert.deepEqual(fs.readFileSync(path.join(dir, file)), fs.readFileSync(path.join(source, file)), file);
  }
}

test('os dois clientes recebem a mesma skill', () => checkCopy(path.join(root, mirror)));

test('o tarball instala em ambos os escopos e permite reinstalação', t => {
  const tmp = fs.mkdtempSync(path.join(fs.realpathSync.native(os.tmpdir()), 'formal-npm-'));
  t.after(() => fs.rmSync(tmp, { recursive: true, force: true }));
  const npm = (...args) => execFileSync(process.execPath, [process.env.npm_execpath, ...args],
    { cwd: root, encoding: 'utf8' });
  const [pack] = JSON.parse(npm('pack', '--json', '--pack-destination', tmp));
  const tarball = path.join(tmp, pack.filename);
  const consumer = path.join(tmp, 'projeto com espaços');
  fs.mkdirSync(consumer);
  npm('install', '--offline', '--ignore-scripts', '--no-audit', '--no-fund', '--no-save', '--prefix', consumer, tarball);
  const cli = path.join(consumer, 'node_modules', '@devcomputaria', name, 'bin/install.cjs');
  assert.ok(fs.existsSync(path.join(consumer, 'node_modules/.bin', name + (process.platform === 'win32' ? '.cmd' : ''))));
  const run = (...args) => {
    const result = spawnSync(process.execPath, [cli, ...args], {
      cwd: consumer, env: { ...process.env, HOME: tmp, USERPROFILE: tmp }, encoding: 'utf8'
    });
    if (result.error) throw result.error;
    assert.equal(result.status, 0, JSON.stringify({
      args, status: result.status, signal: result.signal, stderr: result.stderr, stdout: result.stdout
    }));
  };
  assert.ok(!fs.existsSync(path.join(consumer, '.github')));
  run();
  run('--scope', 'repo', '--target-path', consumer);
  for (const dir of [skill, mirror]) checkCopy(path.join(consumer, dir));
  assert.deepEqual(fs.readFileSync(path.join(consumer, instructions)), fs.readFileSync(path.join(root, instructions)));
  run('--scope', 'user');
  for (const parent of ['.claude', '.copilot']) checkCopy(path.join(tmp, parent, 'skills', name));
  assert.ok(!fs.existsSync(path.join(tmp, instructions)));
  assert.throws(() => run('--scope', 'typo'));
});
