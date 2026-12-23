// Message fields keep their place (23 Dec 2026).
//
// tools/compile-yaml-to-proto.mjs numbers a message's fields by their place in the list, and an app
// that is already installed reads the numbers it was built with. On 23 Dec new fields were put first
// or in the middle of five Portfolio messages: every field after them got a new number, and apps
// built earlier read the wrong values. So: a field is only ever added at the END of a message that
// exists. A changed order, code or type, or a removed field, fails.
//
// The contracts here are compared with an earlier commit: --base <commit>, else the merge base with
// origin/main, else (on main itself) the commit before. No such commit is a failure, never a pass.
// An intended break is listed exactly as this check prints it, in tools/field-order-exceptions.txt.
//
// usage: node tools/check-field-order.mjs [--base <commit>]
// needs: npm install yaml, and git history (a shallow checkout has no base)
import fs from 'node:fs';
import path from 'node:path';
import { execFileSync } from 'node:child_process';
import { fileURLToPath } from 'node:url';
import YAML from 'yaml';

const here = path.dirname(fileURLToPath(import.meta.url));
const EXCEPTIONS_FILE = path.join(here, 'field-order-exceptions.txt');
const FILE = 'ethosapp_mesh_variables.yaml'; // the only file messages are compiled from
const ROOT = 'src/main/contracts';

// The fields of a message in wire order, each as "CODE:TYPE", as the compiler lists them.
export function fieldsOf(entry) {
  const props = Array.isArray(entry.properties) ? entry.properties.filter((p) => p && typeof p === 'object') : [];
  if (props.length) {
    return props.map((p) => `${p['name-code'] || p.name}:${p.repeated ? 'repeated ' : ''}${String(p.type ?? '').toUpperCase()}`);
  }
  const value = entry.default && typeof entry.default === 'object' ? entry.default.value : null;
  if (!value || typeof value !== 'object') return [];
  return Object.entries(value).map(([k, v]) => {
    const type = typeof v === 'number' ? (Number.isInteger(v) ? 'int64' : 'double') : Array.isArray(v) ? 'repeated string' : typeof v === 'boolean' ? 'bool' : 'string';
    return `${k}:${type}`;
  });
}

// [{app, doc}] -> Map("app|CODE" -> fields)
export function messagesOf(files) {
  const out = new Map();
  for (const { app, doc } of files) {
    if (!Array.isArray(doc)) continue;
    for (const e of doc) if (e && typeof e === 'object' && e['name-code']) out.set(`${app}|${e['name-code']}`, fieldsOf(e));
  }
  return out;
}

// The first place each message broke. A message that is new, or gone, has no place to break.
export function breaks(before, after) {
  const out = [];
  for (const [key, was] of before) {
    const now = after.get(key);
    if (!now) continue;
    const i = was.findIndex((f, n) => now[n] !== f);
    if (i >= 0) out.push(`${key} field ${i + 1}: ${was[i]} -> ${now[i] ?? 'removed'}`);
  }
  return out;
}

export function parseExceptions(text) {
  return new Set(text.split('\n').map((l) => l.replace(/\r/g, '').replace(/\s+#.*$/, '').trim()).filter((l) => l && !l.startsWith('#')));
}

export function judge(before, after, exceptions) {
  const all = breaks(before, after);
  return { failures: all.filter((b) => !exceptions.has(b)), allowed: all.filter((b) => exceptions.has(b)) };
}

const appOf = (file) => path.posix.dirname(file).replace(/^.*\/community\/apps\//, '');

export function baseCommit(git, asked) {
  if (asked && !/^0+$/.test(asked)) return git('rev-parse', '--verify', `${asked}^{commit}`);
  const head = git('rev-parse', 'HEAD');
  const base = git('merge-base', 'HEAD', 'origin/main');
  return base === head ? git('rev-parse', '--verify', 'HEAD~1^{commit}') : base;
}

function main() {
  const top = path.join(here, '..');
  const git = (...a) => execFileSync('git', a, { cwd: top, encoding: 'utf8', maxBuffer: 1 << 28, stdio: ['ignore', 'pipe', 'pipe'] }).trim();
  const at = process.argv.indexOf('--base');
  let base, before;
  try {
    base = baseCommit(git, at > 0 ? process.argv[at + 1] : '');
    const names = git('ls-tree', '-r', '--name-only', base, '--', ROOT).split('\n').filter((f) => f.endsWith(`/${FILE}`));
    before = messagesOf(names.map((f) => ({ app: appOf(f), doc: YAML.parse(git('show', `${base}:${f}`)) })));
  } catch (e) {
    console.error(`::error::no earlier contracts to compare with: ${String(e.stderr || e.message).trim()}`);
    process.exit(2);
  }
  const files = [];
  const walk = (dir) => {
    for (const e of fs.readdirSync(path.join(top, dir), { withFileTypes: true })) {
      if (e.isDirectory()) walk(`${dir}/${e.name}`);
      else if (e.name === FILE) files.push(`${dir}/${e.name}`);
    }
  };
  walk(ROOT);
  const after = messagesOf(files.map((f) => ({ app: appOf(f), doc: YAML.parse(fs.readFileSync(path.join(top, f), 'utf8')) })));
  if (!before.size || !after.size) {
    console.error('::error::no messages found to compare: wrong contracts root');
    process.exit(2);
  }
  const { failures, allowed } = judge(before, after, parseExceptions(fs.existsSync(EXCEPTIONS_FILE) ? fs.readFileSync(EXCEPTIONS_FILE, 'utf8') : ''));
  for (const f of failures) {
    console.log(`::error::${f}. Apps already installed read fields by their place: put new fields at the end of the message, and leave the older ones as they were (an intended break goes, exactly as printed, in tools/field-order-exceptions.txt).`);
  }
  console.log(`${before.size} messages compared with ${base.slice(0, 7)}: ${failures.length} broke their field order, ${allowed.length} allowed.`);
  if (failures.length) process.exit(1);
}

if (process.argv[1] && fileURLToPath(import.meta.url) === path.resolve(process.argv[1])) main();
