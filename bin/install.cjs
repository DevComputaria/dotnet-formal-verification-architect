#!/usr/bin/env node
const fs = require('node:fs');
const path = require('node:path');
const os = require('node:os');
const { parseArgs } = require('node:util');

const name = 'dotnet-formal-verification-architect';
const base = path.resolve(__dirname, '..');
const instructions = '.github/instructions/formal-verification.instructions.md';

function copySkill(source, dest) {
  fs.mkdirSync(dest, { recursive: true });
  for (const entry of fs.readdirSync(source, { withFileTypes: true })) {
    const from = path.join(source, entry.name);
    const to = path.join(dest, entry.name);
    if (entry.isDirectory()) copySkill(from, to);
    else fs.copyFileSync(from, to);
  }
}

function install() {
  const { values } = parseArgs({ options: {
    scope: { type: 'string', default: 'repo' },
    'target-path': { type: 'string' },
    help: { type: 'boolean', short: 'h' }
  } });
  if (values.help) {
    console.log('dotnet-formal-verification-architect [--scope repo|user] [--target-path DIRETÓRIO]');
    return;
  }
  if (!['repo', 'user'].includes(values.scope)) throw new Error('Escopo inválido.');
  const user = values.scope === 'user';
  if (user && values['target-path']) throw new Error('--target-path requer --scope repo.');
  const root = fs.realpathSync(user ? os.homedir() : values['target-path'] ?? '.');
  const source = path.join(base, '.github/skills', name);
  for (const parent of [user ? '.copilot' : '.github', '.claude']) {
    const dest = path.join(root, parent, 'skills', name);
    if (!fs.existsSync(dest) || fs.realpathSync(dest) !== fs.realpathSync(source)) {
      copySkill(source, dest);
    }
  }
  if (!user && root !== fs.realpathSync(base)) {
    const dest = path.join(root, instructions);
    fs.mkdirSync(path.dirname(dest), { recursive: true });
    fs.copyFileSync(path.join(base, instructions), dest);
  }
  console.log('Skill instalada em ' + root);
}

try { install(); }
catch (error) { console.error(error.message); process.exitCode = 1; }
